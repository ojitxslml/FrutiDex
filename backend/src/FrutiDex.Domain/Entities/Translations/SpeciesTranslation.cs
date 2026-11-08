namespace FrutiDex.Domain.Entities.Translations;

public class SpeciesTranslation
{
    public int Id { get; set; }
    public int SpeciesId { get; set; }
    
    // Código de idioma ISO: "es", "en", "pt", etc.
    public string LanguageCode { get; set; } = "es";

    // Textos traducibles
    public string CommonName { get; set; } = string.Empty; // "Cereza" vs "Sweet Cherry"
    public string? Description { get; set; }

    // Propiedad de navegación inversa
    public Species Species { get; set; } = null!;
}