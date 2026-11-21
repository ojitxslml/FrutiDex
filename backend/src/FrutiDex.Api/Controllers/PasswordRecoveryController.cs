using System.ComponentModel.DataAnnotations;
using System.Net;
using System.Net.Mail;
using System.Security.Cryptography;
using System.Text;
using FrutiDex.Application.Interfaces;
using FrutiDex.Infrastructure.Contexts;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.DataProtection;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.RateLimiting;
using Microsoft.EntityFrameworkCore;

namespace FrutiDex.Api.Controllers;

[ApiController, AllowAnonymous, Route("api/auth"), EnableRateLimiting("recovery")]
public class PasswordRecoveryController(AppDbContext db, IDataProtectionProvider protection,
    IPasswordHasher passwords, IConfiguration config, IWebHostEnvironment environment, ILogger<PasswordRecoveryController> logger) : ControllerBase
{
    private readonly ITimeLimitedDataProtector tokens = protection.CreateProtector("FrutiDex.PasswordReset.v1").ToTimeLimitedDataProtector();

    public record RequestCode([Required, EmailAddress, MaxLength(254)] string Email);
    public record ResetPassword([Required, MaxLength(2048)] string Token, [Required, MinLength(12), MaxLength(72)] string Password);

    [HttpPost("forgot-password")]
    public async Task<IActionResult> Forgot(RequestCode request, CancellationToken ct)
    {
        var host = config["Smtp:Host"];
        var from = config["Smtp:From"];
        var pickup = environment.IsDevelopment() ? config["Smtp:DevelopmentPickupDirectory"] : null;
        if ((string.IsNullOrWhiteSpace(host) && string.IsNullOrWhiteSpace(pickup)) || string.IsNullOrWhiteSpace(from))
            return StatusCode(503, new { error = "La recuperación por correo no está configurada." });

        var email = request.Email.Trim().ToLowerInvariant();
        var user = await db.Users.AsNoTracking().SingleOrDefaultAsync(u => u.Email == email, ct);
        if (user is not null)
        {
            var token = tokens.Protect($"{user.Id}:{user.PasswordHash}", TimeSpan.FromMinutes(20));
            try
            {
                using var mail = new MailMessage();
                mail.From = new MailAddress(from);
                mail.To.Add(new MailAddress(user.Email));
                mail.Subject = "Recupera tu acceso a FrutiDex";
                mail.Body = $"Pega este código en FrutiDex para cambiar tu contraseña. Caduca en 20 minutos.\n\n{token}\n\nSi no lo solicitaste, puedes ignorar este mensaje.";
                using var smtp = new SmtpClient(host, config.GetValue("Smtp:Port", 587)) { EnableSsl = true };
                if (!string.IsNullOrEmpty(config["Smtp:Username"]))
                    smtp.Credentials = new NetworkCredential(config["Smtp:Username"], config["Smtp:Password"]);
                if (!string.IsNullOrWhiteSpace(pickup))
                {
                    smtp.DeliveryMethod = SmtpDeliveryMethod.SpecifiedPickupDirectory;
                    smtp.PickupDirectoryLocation = pickup;
                    smtp.EnableSsl = false;
                }
                await smtp.SendMailAsync(mail, ct);
            }
            catch (Exception ex) when (ex is SmtpException or FormatException or InvalidOperationException)
            {
                logger.LogError("Password recovery email delivery failed ({ErrorType}).", ex.GetType().Name);
            }
        }
        return Accepted();
    }

    [HttpPost("reset-password")]
    public async Task<IActionResult> Reset(ResetPassword request, CancellationToken ct)
    {
        if (Encoding.UTF8.GetByteCount(request.Password) > 72)
            return BadRequest(new { error = "La contraseña supera los 72 bytes." });
        var invalid = BadRequest(new { error = "Código inválido, vencido o ya utilizado." });
        string payload;
        try { payload = tokens.Unprotect(request.Token.Trim()); }
        catch (CryptographicException) { return invalid; }

        var parts = payload.Split(':', 2);
        if (parts.Length != 2 || !int.TryParse(parts[0], out var id)) return invalid;
        var current = parts[1];
        var hash = passwords.Hash(request.Password);
        var updated = await db.Users.Where(u => u.Id == id && u.PasswordHash == current)
            .ExecuteUpdateAsync(set => set.SetProperty(u => u.PasswordHash, hash)
                .SetProperty(u => u.UpdatedAt, DateTime.UtcNow), ct);
        if (updated == 0) return invalid;
        return NoContent();
    }
}
