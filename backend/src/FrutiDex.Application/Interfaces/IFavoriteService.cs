using FrutiDex.Application.Dtos.Favorite;

namespace FrutiDex.Application.Interfaces;

public interface IFavoriteService
{
    Task<IReadOnlyList<FavoriteResponseDto>> GetUserFavoritesAsync(int userId, string languageCode = "es", CancellationToken cancellationToken = default);
    Task<FavoriteResponseDto> AddFavoriteAsync(int userId, int varietyId, string languageCode = "es", CancellationToken cancellationToken = default);
    Task<bool> RemoveFavoriteAsync(int userId, int varietyId, CancellationToken cancellationToken = default);
    Task<bool> IsFavoriteAsync(int userId, int varietyId, CancellationToken cancellationToken = default);
}

