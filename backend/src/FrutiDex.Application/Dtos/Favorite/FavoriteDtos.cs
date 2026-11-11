namespace FrutiDex.Application.Dtos.Favorite;

public class FavoriteResponseDto
{
    public int Id { get; set; }
    public int VarietyId { get; set; }
    public string VarietyName { get; set; } = string.Empty;
    public string? Description { get; set; }
    public string? SkinColorDescription { get; set; }
    public int SpeciesId { get; set; }
    public string? SpeciesCommonName { get; set; }
    public string? ImageUrl { get; set; }
    public DateTime CreatedAt { get; set; }
}

