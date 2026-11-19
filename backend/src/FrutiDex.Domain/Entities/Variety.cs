using FrutiDex.Domain.Entities.Translations;

namespace FrutiDex.Domain.Entities;

public class Variety
{
    public int Id { get; set; }
    public int SpeciesId { get; set; }

    public string Name { get; set; } = string.Empty;

    public string? BreederOrigin { get; set; }

    public double? BrixMin { get; set; }
    public double? BrixMax { get; set; }
    public double? AcidityLevel { get; set; }
    public string? CaliberStandard { get; set; }
    
    public string? HexColorSample { get; set; }
    public string? ImageUrl { get; set; }

    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;

    public Species Species { get; set; } = null!;
    public ICollection<VarietyTranslation> Translations { get; set; } = new List<VarietyTranslation>();
    public ICollection<HarvestWindow> HarvestWindows { get; set; } = new List<HarvestWindow>();
    public ICollection<Favorite> Favorites { get; set; } = new List<Favorite>();
}
