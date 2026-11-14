using FrutiDex.Application.Dtos.Variety;
using FrutiDex.Domain.Entities;
using FrutiDex.Domain.Entities.Translations;

namespace FrutiDex.Application.Common.Mappings;

public static class VarietyMappingExtensions
{
    public static VarietyResponseDto ToDto(this Variety variety, string languageCode = "es")
    {
        // Buscar traducción en el idioma pedido o usar fallback
        var translation = variety.Translations
            .FirstOrDefault(t => t.LanguageCode.Equals(languageCode, StringComparison.OrdinalIgnoreCase))
            ?? variety.Translations.FirstOrDefault();

        // Nombre de la especie asociada si fue incluida
        var speciesTranslation = variety.Species?.Translations
            .FirstOrDefault(t => t.LanguageCode.Equals(languageCode, StringComparison.OrdinalIgnoreCase))
            ?? variety.Species?.Translations.FirstOrDefault();

        return new VarietyResponseDto
        {
            Id = variety.Id,
            SpeciesId = variety.SpeciesId,
            SpeciesName = speciesTranslation?.CommonName ?? variety.Species?.ScientificName,
            Name = variety.Name,
            BreederOrigin = variety.BreederOrigin,
            BrixMin = variety.BrixMin,
            BrixMax = variety.BrixMax,
            AcidityLevel = variety.AcidityLevel,
            CaliberStandard = variety.CaliberStandard,
            HexColorSample = variety.HexColorSample,
            ImageUrl = variety.ImageUrl,
            Description = translation?.Description,
            SkinColorDescription = translation?.SkinColorDescription,
            HarvestWindows = variety.HarvestWindows.Select(hw => new HarvestWindowDto
            {
                Id = hw.Id,
                StartWeek = hw.StartWeek,
                EndWeek = hw.EndWeek,
                Hemisphere = hw.Hemisphere.ToString(),
                Country = hw.Country,
                RegionName = hw.RegionName
            }).ToList(),
            Translations = variety.Translations.Select(t => new VarietyTranslationDto
            {
                LanguageCode = t.LanguageCode,
                Description = t.Description,
                SkinColorDescription = t.SkinColorDescription
            }).ToList()
        };
    }

    public static Variety ToEntity(this CreateVarietyRequestDto request)
    {
        return new Variety
        {
            SpeciesId = request.SpeciesId,
            Name = request.Name,
            BreederOrigin = request.BreederOrigin,
            BrixMin = request.BrixMin,
            BrixMax = request.BrixMax,
            AcidityLevel = request.AcidityLevel,
            CaliberStandard = request.CaliberStandard,
            HexColorSample = request.HexColorSample,
            ImageUrl = request.ImageUrl,
            Translations = request.Translations.Select(t => new VarietyTranslation
            {
                LanguageCode = t.LanguageCode.ToLower(),
                Description = t.Description,
                SkinColorDescription = t.SkinColorDescription
            }).ToList(),
            HarvestWindows = request.HarvestWindows.Select(hw => new HarvestWindow
            {
                StartWeek = hw.StartWeek,
                EndWeek = hw.EndWeek,
                Hemisphere = hw.Hemisphere,
                Country = hw.Country,
                RegionName = hw.RegionName
            }).ToList()
        };
    }
}

