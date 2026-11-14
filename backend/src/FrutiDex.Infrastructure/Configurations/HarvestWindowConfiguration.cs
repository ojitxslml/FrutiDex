using FrutiDex.Domain.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace FrutiDex.Infrastructure.Configurations;

public class HarvestWindowConfiguration : IEntityTypeConfiguration<HarvestWindow>
{
    public void Configure(EntityTypeBuilder<HarvestWindow> builder)
    {
        builder.ToTable("HarvestWindows");

        builder.HasKey(h => h.Id);

        builder.Property(h => h.StartWeek)
            .IsRequired();

        builder.Property(h => h.EndWeek)
            .IsRequired();

        builder.Property(h => h.Hemisphere)
            .IsRequired();

        builder.Property(h => h.Country)
            .HasMaxLength(100)
            .HasDefaultValue("Chile")
            .IsRequired();

        builder.Property(h => h.RegionName)
            .HasMaxLength(150);
    }
}

