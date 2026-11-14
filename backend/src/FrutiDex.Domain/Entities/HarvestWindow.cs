using FrutiDex.Domain.Enums;

namespace FrutiDex.Domain.Entities;

public class HarvestWindow
{
    public int Id { get; set; }
    public int VarietyId { get; set; }

    // Rango de semanas del año (1 a 52 según calendario ISO)
    public int StartWeek { get; set; } // Ej: Semana 48 (finales de Noviembre)
    public int EndWeek { get; set; }   // Ej: Semana 51 (mediados de Diciembre)

    // Hemisferio donde aplica esta ventana
    public Hemisphere Hemisphere { get; set; } = Hemisphere.South;

    // País donde aplica esta ventana (ej. "Chile", "España", "Perú", "Argentina", "Estados Unidos")
    public string Country { get; set; } = "Chile";

    // Región o valle específico (opcional, ej. "Valle de Curicó", "Valle del Maipo")
    public string? RegionName { get; set; }

    // Navegación inversa
    public Variety Variety { get; set; } = null!;
}