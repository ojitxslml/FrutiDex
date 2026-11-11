using Microsoft.Extensions.DependencyInjection;
using FrutiDex.Application.Interfaces;
using FrutiDex.Application.Services;

namespace FrutiDex.Application;

public static class DependencyInjection
{
    public static IServiceCollection AddApplicationServices(this IServiceCollection services)
    {
        services.AddScoped<ISpeciesService, SpeciesService>();
        services.AddScoped<IVarietyService, VarietyService>();
        services.AddScoped<IAuthService, AuthService>();
        services.AddScoped<IFavoriteService, FavoriteService>();

        return services;
    }
}

