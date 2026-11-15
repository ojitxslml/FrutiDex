using Azure.Storage.Blobs;
using Azure.Storage.Blobs.Models;
using FrutiDex.Application.Interfaces;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.Logging;

namespace FrutiDex.Infrastructure.Services;

public class AzureBlobStorageService : IBlobStorageService
{
    private readonly BlobServiceClient? _blobServiceClient;
    private readonly ILogger<AzureBlobStorageService> _logger;

    public AzureBlobStorageService(IConfiguration configuration, ILogger<AzureBlobStorageService> logger)
    {
        _logger = logger;
        var connectionString = configuration["AzureBlobStorage:ConnectionString"]
            ?? configuration["AzureStorageConnectionString"]
            ?? configuration["AzureBlobStorage--ConnectionString"];

        if (!string.IsNullOrWhiteSpace(connectionString))
        {
            try
            {
                _blobServiceClient = new BlobServiceClient(connectionString);
            }
            catch (Exception ex)
            {
                _logger.LogWarning(ex, "Error al inicializar BlobServiceClient con la cadena de conexión provista.");
            }
        }
        else
        {
            _logger.LogWarning("Azure Storage ConnectionString no está configurada. Configure Azure Key Vault, dotnet user-secrets o variables de entorno.");
        }
    }

    public async Task<string> UploadImageAsync(
        Stream contentStream,
        string fileName,
        string contentType,
        string containerName,
        CancellationToken cancellationToken = default)
    {
        if (_blobServiceClient == null)
        {
            throw new InvalidOperationException("Azure Blob Storage no está configurado. Por favor configure la cadena de conexión mediante Azure Key Vault o dotnet user-secrets.");
        }

        try
        {
            var containerClient = _blobServiceClient.GetBlobContainerClient(containerName.ToLowerInvariant());
            await containerClient.CreateIfNotExistsAsync(PublicAccessType.Blob, cancellationToken: cancellationToken);

            // Clean filename and add unique timestamp prefix
            var cleanFileName = Path.GetFileName(fileName);
            var extension = Path.GetExtension(cleanFileName).ToLowerInvariant();
            if (string.IsNullOrEmpty(extension))
            {
                extension = contentType switch
                {
                    "image/png" => ".png",
                    "image/webp" => ".webp",
                    "image/gif" => ".gif",
                    _ => ".jpg"
                };
            }

            var safeBaseName = Path.GetFileNameWithoutExtension(cleanFileName)
                .Replace(" ", "-")
                .Replace("_", "-");
            
            var uniqueBlobName = $"{DateTime.UtcNow:yyyyMMddHHmmss}_{Guid.NewGuid().ToString("N")[..8]}_{safeBaseName}{extension}";
            var blobClient = containerClient.GetBlobClient(uniqueBlobName);

            var uploadOptions = new BlobUploadOptions
            {
                HttpHeaders = new BlobHttpHeaders
                {
                    ContentType = string.IsNullOrWhiteSpace(contentType) ? "image/jpeg" : contentType,
                    CacheControl = "public, max-age=31536000" // Cache for 1 year
                }
            };

            contentStream.Position = 0;
            await blobClient.UploadAsync(contentStream, uploadOptions, cancellationToken);

            _logger.LogInformation("Image uploaded successfully to Azure Blob: {BlobUri}", blobClient.Uri);
            return blobClient.Uri.ToString();
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error uploading image to Azure Blob container {Container}", containerName);
            throw;
        }
    }

    public async Task<bool> DeleteImageAsync(
        string fileUrl,
        string containerName,
        CancellationToken cancellationToken = default)
    {
        try
        {
            if (_blobServiceClient == null || string.IsNullOrWhiteSpace(fileUrl)) return false;

            var uri = new Uri(fileUrl);
            var blobName = Path.GetFileName(uri.LocalPath);

            var containerClient = _blobServiceClient.GetBlobContainerClient(containerName.ToLowerInvariant());
            var blobClient = containerClient.GetBlobClient(blobName);

            var response = await blobClient.DeleteIfExistsAsync(DeleteSnapshotsOption.IncludeSnapshots, cancellationToken: cancellationToken);
            return response.Value;
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error deleting image from Azure Blob: {Url}", fileUrl);
            return false;
        }
    }
}
