using FrutiDex.Domain.Entities.Translations;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace FrutiDex.Infrastructure.Configurations;

public class SpeciesTranslationConfiguration : IEntityTypeConfiguration<SpeciesTranslation>
{
    public void Configure(EntityTypeBuilder<SpeciesTranslation> builder)
    {
        builder.ToTable("SpeciesTranslations");

        builder.HasKey(t => t.Id);

        builder.Property(t => t.LanguageCode)
            .IsRequired()
            .HasMaxLength(10);

        builder.Property(t => t.CommonName)
            .IsRequired()
            .HasMaxLength(100);

        builder.Property(t => t.Description)
            .HasMaxLength(1000);

        // Índice único compuesto: una especie solo puede tener una traducción por idioma
        builder.HasIndex(t => new { t.SpeciesId, t.LanguageCode })
            .IsUnique();
    }
}

