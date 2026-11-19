using FrutiDex.Application.Dtos.Species;

namespace FrutiDex.Application.Interfaces;

public interface ISpeciesService
{
    Task<IReadOnlyList<SpeciesResponseDto>> GetAllSpeciesAsync(string languageCode = "es", CancellationToken cancellationToken = default);
    Task<SpeciesResponseDto?> GetSpeciesByIdAsync(int id, string languageCode = "es", CancellationToken cancellationToken = default);
    Task<SpeciesResponseDto> CreateSpeciesAsync(CreateSpeciesRequestDto request, CancellationToken cancellationToken = default);
    Task<SpeciesResponseDto?> UpdateSpeciesAsync(int id, UpdateSpeciesRequestDto request, CancellationToken cancellationToken = default);
    Task<bool> UpdateImageUrlAsync(int id, string imageUrl, CancellationToken cancellationToken = default);
    Task<bool> DeleteSpeciesAsync(int id, CancellationToken cancellationToken = default);
}

