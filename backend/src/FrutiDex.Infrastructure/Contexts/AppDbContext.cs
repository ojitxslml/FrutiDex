using Microsoft.EntityFrameworkCore;
using FrutiDex.Domain.Entities;
using FrutiDex.Domain.Entities.Translations;

namespace FrutiDex.Infrastructure.Contexts;

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
    {
    }

    // Tablas del Catálogo
    public DbSet<Species> Species => Set<Species>();
    public DbSet<SpeciesTranslation> SpeciesTranslations => Set<SpeciesTranslation>();
    public DbSet<Variety> Varieties => Set<Variety>();
    public DbSet<VarietyTranslation> VarietyTranslations => Set<VarietyTranslation>();
    public DbSet<HarvestWindow> HarvestWindows => Set<HarvestWindow>();

    // Tablas de Usuarios y Favoritos
    public DbSet<User> Users => Set<User>();
    public DbSet<Favorite> Favorites => Set<Favorite>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);

        // Aplica automáticamente cualquier configuración Fluent API que creemos en la carpeta Configurations/
        modelBuilder.ApplyConfigurationsFromAssembly(typeof(AppDbContext).Assembly);
    }
}