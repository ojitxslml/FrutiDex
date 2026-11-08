using FrutiDex.Domain.Enums;

namespace FrutiDex.Domain.Entities;

public class User
{
    public int Id { get; set; }
    public string Email { get; set; } = string.Empty;
    public string PasswordHash { get; set; } = string.Empty;
    public string DisplayName { get; set; } = string.Empty;

    // Rol: Administrador o Usuario estándar
    public UserRole Role { get; set; } = UserRole.User;

    // Auditoría
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;

    // Relación con sus variedades favoritas
    public ICollection<Favorite> Favorites { get; set; } = new List<Favorite>();
}