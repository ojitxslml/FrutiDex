using FrutiDex.Domain.Entities;

namespace FrutiDex.Domain.Entities.Translations;

public class VarietyTranslation
{
    public int Id { get; set; }
    public int VarietyId { get; set; }

    public string LanguageCode { get; set; } = "es";

    public string? Description { get; set; }
    public string? SkinColorDescription { get; set; }

    public Variety Variety { get; set; } = null!;
}
