using FrutiDex.Domain.Entities.Translations;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace FrutiDex.Infrastructure.Configurations;

public class VarietyTranslationConfiguration : IEntityTypeConfiguration<VarietyTranslation>
{
    public void Configure(EntityTypeBuilder<VarietyTranslation> builder)
    {
        builder.ToTable("VarietyTranslations");

        builder.HasKey(t => t.Id);

        builder.Property(t => t.LanguageCode)
            .IsRequired()
            .HasMaxLength(10);

        builder.Property(t => t.SkinColorDescription)
            .HasMaxLength(100);

        builder.Property(t => t.Description)
            .HasMaxLength(2000);

        // Índice único compuesto: una variedad solo puede tener una traducción por idioma
        builder.HasIndex(t => new { t.VarietyId, t.LanguageCode })
            .IsUnique();
    }
}

