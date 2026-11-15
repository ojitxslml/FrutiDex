using FrutiDex.Application.Dtos.Species;
using FrutiDex.Domain.Entities;
using FrutiDex.Domain.Entities.Translations;

namespace FrutiDex.Application.Common.Mappings;

public static class SpeciesMappingExtensions
{
    public static SpeciesResponseDto ToDto(this Species species, string languageCode = "es")
    {
        // Buscar traducción en el idioma pedido, o tomar la primera disponible / español como fallback
        var translation = species.Translations
            .FirstOrDefault(t => t.LanguageCode.Equals(languageCode, StringComparison.OrdinalIgnoreCase))
            ?? species.Translations.FirstOrDefault();

        return new SpeciesResponseDto
        {
            Id = species.Id,
            CommonName = translation?.CommonName ?? "Sin nombre",
            ScientificName = species.ScientificName,
            Description = translation?.Description,
            IconName = species.IconName,
            ImageUrl = species.ImageUrl,
            VarietiesCount = species.Varieties?.Count ?? 0,
            Translations = species.Translations.Select(t => new SpeciesTranslationDto
            {
                LanguageCode = t.LanguageCode,
                CommonName = t.CommonName,
                Description = t.Description
            }).ToList()
        };
    }

    public static Species ToEntity(this CreateSpeciesRequestDto request)
    {
        return new Species
        {
            ScientificName = request.ScientificName,
            IconName = request.IconName,
            ImageUrl = request.ImageUrl,
            Translations = request.Translations.Select(t => new SpeciesTranslation
            {
                LanguageCode = t.LanguageCode.ToLower(),
                CommonName = t.CommonName,
                Description = t.Description
            }).ToList()
        };
    }
}

