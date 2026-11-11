using FrutiDex.Application.Dtos.Favorite;
using FrutiDex.Application.Interfaces;
using FrutiDex.Domain.Entities;

namespace FrutiDex.Application.Services;

public class FavoriteService : IFavoriteService
{
    private readonly IFavoriteRepository _favoriteRepository;
    private readonly IVarietyRepository _varietyRepository;

    public FavoriteService(
        IFavoriteRepository favoriteRepository,
        IVarietyRepository varietyRepository)
    {
        _favoriteRepository = favoriteRepository;
        _varietyRepository = varietyRepository;
    }

    public async Task<IReadOnlyList<FavoriteResponseDto>> GetUserFavoritesAsync(
        int userId,
        string languageCode = "es",
        CancellationToken cancellationToken = default)
    {
        var favorites = await _favoriteRepository.GetByUserIdAsync(userId, cancellationToken);

        return favorites.Select(f => MapToDto(f, languageCode)).ToList();
    }

    public async Task<FavoriteResponseDto> AddFavoriteAsync(
        int userId,
        int varietyId,
        string languageCode = "es",
        CancellationToken cancellationToken = default)
    {
        var variety = await _varietyRepository.GetByIdAsync(varietyId, cancellationToken);
        if (variety == null)
        {
            throw new KeyNotFoundException($"No se encontró la variedad con ID {varietyId}.");
        }

        var alreadyFavorite = await _favoriteRepository.IsFavoriteAsync(userId, varietyId, cancellationToken);
        if (alreadyFavorite)
        {
            var existingFavorites = await _favoriteRepository.GetByUserIdAsync(userId, cancellationToken);
            var existing = existingFavorites.First(f => f.VarietyId == varietyId);
            return MapToDto(existing, languageCode);
        }

        var favorite = new Favorite
        {
            UserId = userId,
            VarietyId = varietyId,
            CreatedAt = DateTime.UtcNow
        };

        var created = await _favoriteRepository.AddAsync(favorite, cancellationToken);
        
        // Cargar entidad completa para DTO de respuesta
        created.Variety = variety;

        return MapToDto(created, languageCode);
    }

    public async Task<bool> RemoveFavoriteAsync(
        int userId,
        int varietyId,
        CancellationToken cancellationToken = default)
    {
        var isFavorite = await _favoriteRepository.IsFavoriteAsync(userId, varietyId, cancellationToken);
        if (!isFavorite)
        {
            return false;
        }

        await _favoriteRepository.DeleteAsync(userId, varietyId, cancellationToken);
        return true;
    }

    public async Task<bool> IsFavoriteAsync(
        int userId,
        int varietyId,
        CancellationToken cancellationToken = default)
    {
        return await _favoriteRepository.IsFavoriteAsync(userId, varietyId, cancellationToken);
    }

    private static FavoriteResponseDto MapToDto(Favorite favorite, string languageCode)
    {
        var variety = favorite.Variety;
        var varietyTranslation = variety?.Translations.FirstOrDefault(t => t.LanguageCode.Equals(languageCode, StringComparison.OrdinalIgnoreCase))
                               ?? variety?.Translations.FirstOrDefault(t => t.LanguageCode == "es")
                               ?? variety?.Translations.FirstOrDefault();

        var species = variety?.Species;
        var speciesTranslation = species?.Translations.FirstOrDefault(t => t.LanguageCode.Equals(languageCode, StringComparison.OrdinalIgnoreCase))
                               ?? species?.Translations.FirstOrDefault(t => t.LanguageCode == "es")
                               ?? species?.Translations.FirstOrDefault();

        return new FavoriteResponseDto
        {
            Id = favorite.Id,
            VarietyId = favorite.VarietyId,
            VarietyName = variety?.Name ?? string.Empty,
            Description = varietyTranslation?.Description,
            SkinColorDescription = varietyTranslation?.SkinColorDescription,
            SpeciesId = variety?.SpeciesId ?? 0,
            SpeciesCommonName = speciesTranslation?.CommonName ?? species?.ScientificName,
            ImageUrl = variety?.ImageUrl,
            CreatedAt = favorite.CreatedAt
        };
    }
}

