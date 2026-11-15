namespace FrutiDex.Application.Dtos.Species;

public class SpeciesTranslationDto
{
    public string LanguageCode { get; set; } = "es";
    public string CommonName { get; set; } = string.Empty;
    public string? Description { get; set; }
}

public class SpeciesResponseDto
{
    public int Id { get; set; }
    public string CommonName { get; set; } = string.Empty;
    public string? ScientificName { get; set; }
    public string? Description { get; set; }
    public string? IconName { get; set; }
    public string? ImageUrl { get; set; }
    public int VarietiesCount { get; set; }
    public List<SpeciesTranslationDto> Translations { get; set; } = new();
}

public class CreateSpeciesRequestDto
{
    public string? ScientificName { get; set; }
    public string? IconName { get; set; }
    public string? ImageUrl { get; set; }
    public List<SpeciesTranslationDto> Translations { get; set; } = new();
}

public class UpdateSpeciesRequestDto
{
    public string? ScientificName { get; set; }
    public string? IconName { get; set; }
    public string? ImageUrl { get; set; }
    public List<SpeciesTranslationDto> Translations { get; set; } = new();
}

