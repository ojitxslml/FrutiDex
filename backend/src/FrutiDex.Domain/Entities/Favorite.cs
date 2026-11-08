namespace FrutiDex.Domain.Entities;

public class Favorite
{
    public int Id { get; set; }
    public int UserId { get; set; }
    public int VarietyId { get; set; }

    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    // Propiedades de navegación
    public User User { get; set; } = null!;
    public Variety Variety { get; set; } = null!;
}