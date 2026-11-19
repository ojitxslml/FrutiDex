using FrutiDex.Application.Interfaces;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace FrutiDex.Api.Controllers;

[ApiController]
[Route("api/[controller]")]
[Authorize(Roles = "Admin")]
public class MediaController : ControllerBase
{
    private readonly IBlobStorageService _blobStorageService;
    private readonly IConfiguration _configuration;
    private readonly ILogger<MediaController> _logger;

    private static readonly HashSet<string> AllowedExtensions = new(StringComparer.OrdinalIgnoreCase)
    {
        ".jpg", ".jpeg", ".png", ".webp", ".gif"
    };

    private static readonly HashSet<string> AllowedContentTypes = new(StringComparer.OrdinalIgnoreCase)
    {
        "image/jpeg", "image/png", "image/webp", "image/gif"
    };

    private const long MaxFileSize = 10 * 1024 * 1024; // 10 MB

    public MediaController(
        IBlobStorageService blobStorageService,
        IConfiguration configuration,
        ILogger<MediaController> logger)
    {
        _blobStorageService = blobStorageService;
        _configuration = configuration;
        _logger = logger;
    }

    /// <summary>
    /// Sube una fotografía de especie botánica a Azure Blob Storage (contenedor: fd-species).
    /// </summary>
    [HttpPost("upload/species")]
    [Consumes("multipart/form-data")]
    public async Task<IActionResult> UploadSpeciesImage(
        [FromForm] IFormFile file,
        CancellationToken cancellationToken = default)
    {
        var containerName = _configuration["AzureBlobStorage:SpeciesContainer"] ?? "fd-species";
        return await ProcessImageUploadAsync(file, containerName, cancellationToken);
    }

    /// <summary>
    /// Sube una fotografía de variedad o cultivar a Azure Blob Storage (contenedor: fd-varieties).
    /// </summary>
    [HttpPost("upload/variety")]
    [Consumes("multipart/form-data")]
    public async Task<IActionResult> UploadVarietyImage(
        [FromForm] IFormFile file,
        CancellationToken cancellationToken = default)
    {
        var containerName = _configuration["AzureBlobStorage:VarietiesContainer"] ?? "fd-varieties";
        return await ProcessImageUploadAsync(file, containerName, cancellationToken);
    }

    private async Task<IActionResult> ProcessImageUploadAsync(
        IFormFile file,
        string containerName,
        CancellationToken cancellationToken)
    {
        if (file == null || file.Length == 0)
        {
            return BadRequest(new { message = "No se ha proporcionado ningún archivo para subir." });
        }

        if (file.Length > MaxFileSize)
        {
            return BadRequest(new { message = "El archivo excede el tamaño máximo permitido de 10 MB." });
        }

        var extension = Path.GetExtension(file.FileName);
        if (string.IsNullOrEmpty(extension) || !AllowedExtensions.Contains(extension))
        {
            return BadRequest(new { message = "Formato no válido. Se permiten únicamente imágenes JPG, PNG, WEBP o GIF." });
        }

        try
        {
            using var stream = file.OpenReadStream();
            var contentType = file.ContentType;
            if (string.IsNullOrEmpty(contentType) || !AllowedContentTypes.Contains(contentType))
            {
                contentType = extension.ToLowerInvariant() switch
                {
                    ".png" => "image/png",
                    ".webp" => "image/webp",
                    ".gif" => "image/gif",
                    _ => "image/jpeg"
                };
            }

            var url = await _blobStorageService.UploadImageAsync(
                stream,
                file.FileName,
                contentType,
                containerName,
                cancellationToken);

            return Ok(new
            {
                url,
                fileName = file.FileName,
                size = file.Length,
                container = containerName
            });
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error al procesar subida de imagen a Azure Blob Storage en contenedor {Container}", containerName);
            return StatusCode(500, new { message = "Error interno al subir la imagen a Azure Blob Storage." });
        }
    }
}
