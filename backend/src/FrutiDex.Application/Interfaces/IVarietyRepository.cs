using FrutiDex.Domain.Entities;
using FrutiDex.Domain.Enums;

namespace FrutiDex.Application.Interfaces;

public interface IVarietyRepository
{
    Task<Variety?> GetByIdAsync(int id, CancellationToken cancellationToken = default);
    Task<IReadOnlyList<Variety>> GetAllAsync(CancellationToken cancellationToken = default);
    Task<IReadOnlyList<Variety>> GetBySpeciesIdAsync(int speciesId, CancellationToken cancellationToken = default);
    Task<IReadOnlyList<Variety>> GetByHarvestWeekAsync(int weekNumber, Hemisphere hemisphere, CancellationToken cancellationToken = default);
    Task<Variety> AddAsync(Variety variety, CancellationToken cancellationToken = default);
    Task<bool> UpdateImageUrlAsync(int id, string imageUrl, CancellationToken cancellationToken = default);
    Task UpdateAsync(Variety variety, CancellationToken cancellationToken = default);
    Task DeleteAsync(Variety variety, CancellationToken cancellationToken = default);
    Task<bool> ExistsAsync(int id, CancellationToken cancellationToken = default);
}



