using FrutiDex.Domain.Entities;

namespace FrutiDex.Domain.Entities.Translations;

public class VarietyTranslation
{
    public int Id { get; set; }
    public int VarietyId { get; set; }

    // Código de idioma ISO: "es", "en", "pt"
    public string LanguageCode { get; set; } = "es";

    // Textos descriptivos en el idioma seleccionado
    public string? Description { get; set; }
    public string? SkinColorDescription { get; set; } // "Rojo caoba oscuro" vs "Dark mahogany red"

    // Navegación inversa
    public Variety Variety { get; set; } = null!;
}