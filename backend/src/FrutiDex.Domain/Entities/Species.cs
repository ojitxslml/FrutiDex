using FrutiDex.Domain.Entities.Translations;

namespace FrutiDex.Domain.Entities;
public class Species
{
    public int Id { get; set; }
    
    public string? ScientificName { get; set; }
    
    public string? IconName { get; set; }
    public string? ImageUrl { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;
    public ICollection<SpeciesTranslation> Translations { get; set; } = new List<SpeciesTranslation>();
    public ICollection<Variety> Varieties { get; set; } = new List<Variety>();
}
