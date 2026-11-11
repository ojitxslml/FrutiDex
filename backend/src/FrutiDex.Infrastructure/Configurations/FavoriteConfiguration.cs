using FrutiDex.Domain.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace FrutiDex.Infrastructure.Configurations;

public class FavoriteConfiguration : IEntityTypeConfiguration<Favorite>
{
    public void Configure(EntityTypeBuilder<Favorite> builder)
    {
        builder.ToTable("Favorites");

        builder.HasKey(f => f.Id);

        builder.Property(f => f.CreatedAt)
            .IsRequired();

        // Un usuario no puede marcar como favorita la misma variedad más de una vez
        builder.HasIndex(f => new { f.UserId, f.VarietyId })
            .IsUnique();

        builder.HasOne(f => f.User)
            .WithMany(u => u.Favorites)
            .HasForeignKey(f => f.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.HasOne(f => f.Variety)
            .WithMany(v => v.Favorites)
            .HasForeignKey(f => f.VarietyId)
            .OnDelete(DeleteBehavior.Cascade);
    }
}

