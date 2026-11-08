using FrutiDex.Domain.Entities.Translations;

namespace FrutiDex.Domain.Entities;

public class Variety
{
    public int Id { get; set; }
    public int SpeciesId { get; set; }

    // Nombre comercial universal (ej. "Santina", "Lapins", "Cripps Pink")
    public string Name { get; set; } = string.Empty;

    // Origen u obtentor (ej. "Canadá - Summerland", "EE.UU. - Davis")
    public string? BreederOrigin { get; set; }

    // Parámetros técnicos agronómicos
    public double? BrixMin { get; set; }       // Grados Brix mínimos
    public double? BrixMax { get; set; }       // Grados Brix máximos
    public double? AcidityLevel { get; set; }  // Acidez (g/L)
    public string? CaliberStandard { get; set; } // Calibre esperado (ej. "28-30mm")
    
    // Muestra visual del color de piel (código hexadecimal ej. "#58111A")
    public string? HexColorSample { get; set; }
    public string? ImageUrl { get; set; }

    // Fechas de auditoría
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;

    // Propiedades de navegación
    public Species Species { get; set; } = null!;
    public ICollection<VarietyTranslation> Translations { get; set; } = new List<VarietyTranslation>();
    public ICollection<HarvestWindow> HarvestWindows { get; set; } = new List<HarvestWindow>();
    public ICollection<Favorite> Favorites { get; set; } = new List<Favorite>();
}