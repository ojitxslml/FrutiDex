using System.ComponentModel.DataAnnotations;

namespace FrutiDex.Application.Dtos;

public sealed class UpdateImageRequest : IValidatableObject
{
    [Required]
    [MaxLength(500)]
    public string? ImageUrl { get; init; }

    public IEnumerable<ValidationResult> Validate(ValidationContext validationContext)
    {
        if (!Uri.TryCreate(ImageUrl?.Trim(), UriKind.Absolute, out var url)
            || url.Scheme != Uri.UriSchemeHttps
            || string.IsNullOrEmpty(url.Host))
        {
            yield return new ValidationResult("Ingresa una URL HTTPS de imagen.", [nameof(ImageUrl)]);
        }
    }
}
