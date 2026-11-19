using Microsoft.EntityFrameworkCore;
using FrutiDex.Domain.Entities;
using FrutiDex.Domain.Entities.Translations;

namespace FrutiDex.Infrastructure.Contexts;

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
    {
    }

    public DbSet<Species> Species => Set<Species>();
    public DbSet<SpeciesTranslation> SpeciesTranslations => Set<SpeciesTranslation>();
    public DbSet<Variety> Varieties => Set<Variety>();
    public DbSet<VarietyTranslation> VarietyTranslations => Set<VarietyTranslation>();
    public DbSet<HarvestWindow> HarvestWindows => Set<HarvestWindow>();

    public DbSet<User> Users => Set<User>();
    public DbSet<Favorite> Favorites => Set<Favorite>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);

        modelBuilder.ApplyConfigurationsFromAssembly(typeof(AppDbContext).Assembly);
    }
}
