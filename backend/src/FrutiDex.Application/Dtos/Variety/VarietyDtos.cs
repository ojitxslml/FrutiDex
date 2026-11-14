using FrutiDex.Domain.Enums;

namespace FrutiDex.Application.Dtos.Variety;

public class VarietyTranslationDto
{
    public string LanguageCode { get; set; } = "es";
    public string? Description { get; set; }
    public string? SkinColorDescription { get; set; }
}

public class HarvestWindowDto
{
    public int Id { get; set; }
    public int StartWeek { get; set; }
    public int EndWeek { get; set; }
    public string Hemisphere { get; set; } = string.Empty;
    public string Country { get; set; } = "Chile";
    public string? RegionName { get; set; }
}

public class CreateHarvestWindowRequestDto
{
    public int StartWeek { get; set; }
    public int EndWeek { get; set; }
    public Hemisphere Hemisphere { get; set; } = Hemisphere.South;
    public string Country { get; set; } = "Chile";
    public string? RegionName { get; set; }
}

public class VarietyResponseDto
{
    public int Id { get; set; }
    public int SpeciesId { get; set; }
    public string? SpeciesName { get; set; }

    // Nombre comercial universal (ej. "Santina")
    public string Name { get; set; } = string.Empty;
    public string? BreederOrigin { get; set; }

    // Parámetros técnicos agronómicos
    public double? BrixMin { get; set; }
    public double? BrixMax { get; set; }
    public double? AcidityLevel { get; set; }
    public string? CaliberStandard { get; set; }
    public string? HexColorSample { get; set; }
    public string? ImageUrl { get; set; }

    // Textos traducidos según el idioma solicitado
    public string? Description { get; set; }
    public string? SkinColorDescription { get; set; }

    // Ventanas de cosecha
    public List<HarvestWindowDto> HarvestWindows { get; set; } = new();

    // Traducciones completas (para edición/administración)
    public List<VarietyTranslationDto> Translations { get; set; } = new();
}

public class CreateVarietyRequestDto
{
    public int SpeciesId { get; set; }
    public string Name { get; set; } = string.Empty;
    public string? BreederOrigin { get; set; }
    public double? BrixMin { get; set; }
    public double? BrixMax { get; set; }
    public double? AcidityLevel { get; set; }
    public string? CaliberStandard { get; set; }
    public string? HexColorSample { get; set; }
    public string? ImageUrl { get; set; }
    public List<VarietyTranslationDto> Translations { get; set; } = new();
    public List<CreateHarvestWindowRequestDto> HarvestWindows { get; set; } = new();
}

public class UpdateVarietyRequestDto
{
    public string Name { get; set; } = string.Empty;
    public string? BreederOrigin { get; set; }
    public double? BrixMin { get; set; }
    public double? BrixMax { get; set; }
    public double? AcidityLevel { get; set; }
    public string? CaliberStandard { get; set; }
    public string? HexColorSample { get; set; }
    public string? ImageUrl { get; set; }
    public List<VarietyTranslationDto> Translations { get; set; } = new();
    public List<CreateHarvestWindowRequestDto> HarvestWindows { get; set; } = new();
}

