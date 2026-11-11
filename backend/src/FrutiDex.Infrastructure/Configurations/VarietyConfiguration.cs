using FrutiDex.Domain.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace FrutiDex.Infrastructure.Configurations;

public class VarietyConfiguration : IEntityTypeConfiguration<Variety>
{
    public void Configure(EntityTypeBuilder<Variety> builder)
    {
        builder.ToTable("Varieties");

        builder.HasKey(v => v.Id);

        builder.Property(v => v.Name)
            .IsRequired()
            .HasMaxLength(150);

        builder.Property(v => v.BreederOrigin)
            .HasMaxLength(200);

        builder.Property(v => v.CaliberStandard)
            .HasMaxLength(50);

        builder.Property(v => v.HexColorSample)
            .HasMaxLength(10);

        builder.Property(v => v.ImageUrl)
            .HasMaxLength(500);

        builder.Property(v => v.CreatedAt)
            .IsRequired();

        builder.Property(v => v.UpdatedAt)
            .IsRequired();

        builder.HasMany(v => v.Translations)
            .WithOne(t => t.Variety)
            .HasForeignKey(t => t.VarietyId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.HasMany(v => v.HarvestWindows)
            .WithOne(h => h.Variety)
            .HasForeignKey(h => h.VarietyId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.HasMany(v => v.Favorites)
            .WithOne(f => f.Variety)
            .HasForeignKey(f => f.VarietyId)
            .OnDelete(DeleteBehavior.Cascade);
    }
}

