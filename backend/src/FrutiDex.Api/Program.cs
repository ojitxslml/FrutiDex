using System.Text;
using Azure.Identity;
using FrutiDex.Api.Middlewares;
using FrutiDex.Application;
using FrutiDex.Infrastructure;
using FrutiDex.Infrastructure.Contexts;
using FrutiDex.Infrastructure.Data;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using Scalar.AspNetCore;

var builder = WebApplication.CreateBuilder(args);

// Configuración opcional de Azure Key Vault (en nube o si VaultUri está configurado)
var keyVaultUri = builder.Configuration["KeyVault:VaultUri"];
if (!string.IsNullOrWhiteSpace(keyVaultUri))
{
    try
    {
        builder.Configuration.AddAzureKeyVault(
            new Uri(keyVaultUri),
            new DefaultAzureCredential());
    }
    catch (Exception ex)
    {
        Console.WriteLine($"[KeyVault] Aviso: No se pudo conectar a Azure Key Vault ({keyVaultUri}): {ex.Message}");
    }
}

// 1. Inyección de dependencias de Application e Infrastructure
builder.Services.AddApplicationServices();
builder.Services.AddInfrastructureServices(builder.Configuration);

// 2. Configuración de Autenticación con JWT Bearer
var jwtKey = builder.Configuration["Jwt:Key"] ?? "FrutiDexSuperSecretSecurityKeyThatIsAtLeast32BytesLong2026!";
var jwtIssuer = builder.Configuration["Jwt:Issuer"] ?? "FrutiDexApi";
var jwtAudience = builder.Configuration["Jwt:Audience"] ?? "FrutiDexApp";

builder.Services.AddAuthentication(options =>
{
    options.DefaultAuthenticateScheme = JwtBearerDefaults.AuthenticationScheme;
    options.DefaultChallengeScheme = JwtBearerDefaults.AuthenticationScheme;
})
.AddJwtBearer(options =>
{
    options.RequireHttpsMetadata = false;
    options.SaveToken = true;
    options.TokenValidationParameters = new TokenValidationParameters
    {
        ValidateIssuerSigningKey = true,
        IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwtKey)),
        ValidateIssuer = true,
        ValidIssuer = jwtIssuer,
        ValidateAudience = true,
        ValidAudience = jwtAudience,
        ValidateLifetime = true,
        ClockSkew = TimeSpan.Zero
    };
});

builder.Services.AddAuthorization();

// 3. CORS para permitir peticiones desde app móvil Flutter y clientes web
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowAll", policy =>
    {
        policy.AllowAnyOrigin()
              .AllowAnyMethod()
              .AllowAnyHeader();
    });
});

builder.Services.AddControllers();

// 4. OpenAPI / Swagger / Scalar
builder.Services.AddOpenApi();

var app = builder.Build();

// 5. Middleware global de manejo de excepciones
app.UseMiddleware<GlobalExceptionHandlerMiddleware>();

// 6. Pipeline HTTP y documentación interactiva
app.MapOpenApi();
app.MapScalarApiReference(options =>
{
    options.WithTitle("FrutiDex API - Documentación Interactiva")
           .WithTheme(ScalarTheme.DeepSpace)
           .WithDefaultHttpClient(ScalarTarget.CSharp, ScalarClient.HttpClient);
});

// Redirigir la raíz directamente a la documentación de Scalar
app.MapGet("/", () => Results.Redirect("/scalar/v1"));

app.UseCors("AllowAll");

app.UseAuthentication();
app.UseAuthorization();

app.MapControllers();

// 7. Migración automática y Seeder de datos iniciales
using (var scope = app.Services.CreateScope())
{
    var context = scope.ServiceProvider.GetRequiredService<AppDbContext>();
    await context.Database.MigrateAsync();
    await DbSeeder.SeedAsync(context);
}

app.Run();
