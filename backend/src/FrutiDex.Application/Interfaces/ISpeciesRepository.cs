using FrutiDex.Domain.Entities;

namespace FrutiDex.Application.Interfaces;

public interface ISpeciesRepository
{
    Task<Species?> GetByIdAsync(int id, CancellationToken cancellationToken = default);

    Task<IReadOnlyList<Species>> GetAllAsync(CancellationToken cancellationToken = default);

    Task<Species> AddAsync(Species species, CancellationToken cancellationToken = default);
    Task<bool> UpdateImageUrlAsync(int id, string imageUrl, CancellationToken cancellationToken = default);
    Task UpdateAsync(Species species, CancellationToken cancellationToken = default);
    Task DeleteAsync(Species species, CancellationToken cancellationToken = default);

    Task<bool> ExistsAsync(int id, CancellationToken cancellationToken = default);
}
