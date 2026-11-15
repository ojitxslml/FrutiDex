using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using FrutiDex.Application.Interfaces;
using FrutiDex.Infrastructure.Contexts;
using FrutiDex.Infrastructure.Repositories;
using FrutiDex.Infrastructure.Services;

namespace FrutiDex.Infrastructure;

public static class DependencyInjection
{
    public static IServiceCollection AddInfrastructureServices(this IServiceCollection services, IConfiguration configuration)
    {
        var connectionString = configuration.GetConnectionString("DefaultConnection")
            ?? "Server=(localdb)\\mssqllocaldb;Database=FrutiDexDb;Trusted_Connection=True;MultipleActiveResultSets=true";

        services.AddDbContext<AppDbContext>(options =>
            options.UseSqlServer(connectionString));

        services.AddScoped<ISpeciesRepository, SpeciesRepository>();
        services.AddScoped<IVarietyRepository, VarietyRepository>();
        services.AddScoped<IHarvestWindowRepository, HarvestWindowRepository>();
        services.AddScoped<IUserRepository, UserRepository>();
        services.AddScoped<IFavoriteRepository, FavoriteRepository>();

        services.AddSingleton<IPasswordHasher, PasswordHasher>();
        services.AddScoped<IJwtTokenGenerator, JwtTokenGenerator>();
        services.AddScoped<IBlobStorageService, AzureBlobStorageService>();

        services.AddHttpClient<IFaoCropCalendarService, FaoCropCalendarService>(client =>
        {
            client.BaseAddress = new Uri("https://api-cropcalendar.apps.fao.org/api/v1/");
        });

        return services;
    }
}

