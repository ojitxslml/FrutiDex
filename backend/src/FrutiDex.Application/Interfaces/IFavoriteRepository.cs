using FrutiDex.Domain.Entities;

namespace FrutiDex.Application.Interfaces;

public interface IFavoriteRepository
{
    Task<IReadOnlyList<Favorite>> GetByUserIdAsync(int userId, CancellationToken cancellationToken = default);
    Task<Favorite> AddAsync(Favorite favorite, CancellationToken cancellationToken = default);
    Task DeleteAsync(int userId, int varietyId, CancellationToken cancellationToken = default);
    Task<bool> IsFavoriteAsync(int userId, int varietyId, CancellationToken cancellationToken = default);
}

