using FrutiDex.Domain.Entities.Translations;

namespace FrutiDex.Domain.Entities;
public class Species
{
    public int Id { get; set; }
    
    // El nombre científico binomial es en latín, universal en cualquier idioma
    public string? ScientificName { get; set; }
    
    // Identificador del ícono o recurso gráfico
    public string? IconName { get; set; }
    // URL de la fotografía representativa (Azure Blob Storage o catálogo)
    public string? ImageUrl { get; set; }
    // Fechas de auditoría
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;
    // Relaciones
    public ICollection<SpeciesTranslation> Translations { get; set; } = new List<SpeciesTranslation>();
    public ICollection<Variety> Varieties { get; set; } = new List<Variety>();
}
