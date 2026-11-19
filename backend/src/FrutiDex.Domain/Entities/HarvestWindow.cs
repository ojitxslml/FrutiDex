using FrutiDex.Domain.Enums;

namespace FrutiDex.Domain.Entities;

public class HarvestWindow
{
    public int Id { get; set; }
    public int VarietyId { get; set; }

    public int StartWeek { get; set; }
    public int EndWeek { get; set; }

    public Hemisphere Hemisphere { get; set; } = Hemisphere.South;

    public string Country { get; set; } = "Chile";

    public string? RegionName { get; set; }

    public Variety Variety { get; set; } = null!;
}
