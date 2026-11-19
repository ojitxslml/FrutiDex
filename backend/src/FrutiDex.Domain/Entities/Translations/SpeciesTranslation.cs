namespace FrutiDex.Domain.Entities.Translations;

public class SpeciesTranslation
{
    public int Id { get; set; }
    public int SpeciesId { get; set; }
    
    public string LanguageCode { get; set; } = "es";

    public string CommonName { get; set; } = string.Empty;
    public string? Description { get; set; }

    public Species Species { get; set; } = null!;
}
