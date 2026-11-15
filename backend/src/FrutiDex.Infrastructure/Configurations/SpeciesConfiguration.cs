using FrutiDex.Domain.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace FrutiDex.Infrastructure.Configurations;

public class SpeciesConfiguration : IEntityTypeConfiguration<Species>
{
    public void Configure(EntityTypeBuilder<Species> builder)
    {
        builder.ToTable("Species");

        builder.HasKey(s => s.Id);

        builder.Property(s => s.ScientificName)
            .HasMaxLength(150);

        builder.Property(s => s.IconName)
            .HasMaxLength(100);

        builder.Property(s => s.ImageUrl)
            .HasMaxLength(500);

        builder.Property(s => s.CreatedAt)
            .IsRequired();

        builder.Property(s => s.UpdatedAt)
            .IsRequired();

        builder.HasMany(s => s.Translations)
            .WithOne(t => t.Species)
            .HasForeignKey(t => t.SpeciesId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.HasMany(s => s.Varieties)
            .WithOne(v => v.Species)
            .HasForeignKey(v => v.SpeciesId)
            .OnDelete(DeleteBehavior.Restrict);
    }
}

