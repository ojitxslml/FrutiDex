namespace FrutiDex.Application.Interfaces;

public interface IBlobStorageService
{
    Task<string> UploadImageAsync(
        Stream contentStream,
        string fileName,
        string contentType,
        string containerName,
        CancellationToken cancellationToken = default);

    Task<bool> DeleteImageAsync(
        string fileUrl,
        string containerName,
        CancellationToken cancellationToken = default);
}
