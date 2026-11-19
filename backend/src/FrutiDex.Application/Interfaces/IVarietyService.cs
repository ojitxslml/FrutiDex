using FrutiDex.Application.Dtos.Variety;
using FrutiDex.Domain.Enums;

namespace FrutiDex.Application.Interfaces;

public interface IVarietyService
{
    Task<VarietyResponseDto?> GetVarietyByIdAsync(int id, string languageCode = "es", CancellationToken cancellationToken = default);
    Task<IReadOnlyList<VarietyResponseDto>> GetAllVarietiesAsync(string languageCode = "es", CancellationToken cancellationToken = default);
    Task<IReadOnlyList<VarietyResponseDto>> GetVarietiesBySpeciesAsync(int speciesId, string languageCode = "es", CancellationToken cancellationToken = default);
    Task<IReadOnlyList<VarietyResponseDto>> GetVarietiesByHarvestWeekAsync(int weekNumber, Hemisphere hemisphere, string languageCode = "es", CancellationToken cancellationToken = default);
    Task<VarietyResponseDto> CreateVarietyAsync(CreateVarietyRequestDto request, CancellationToken cancellationToken = default);
    Task<VarietyResponseDto?> UpdateVarietyAsync(int id, UpdateVarietyRequestDto request, CancellationToken cancellationToken = default);
    Task<bool> UpdateImageUrlAsync(int id, string imageUrl, CancellationToken cancellationToken = default);
    Task<bool> DeleteVarietyAsync(int id, CancellationToken cancellationToken = default);
}

