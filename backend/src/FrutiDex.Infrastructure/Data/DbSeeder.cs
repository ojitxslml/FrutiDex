using System.Text.Json.Nodes;
using BCrypt.Net;
using FrutiDex.Domain.Entities;
using FrutiDex.Domain.Entities.Translations;
using FrutiDex.Domain.Enums;
using FrutiDex.Infrastructure.Contexts;
using Microsoft.EntityFrameworkCore;

namespace FrutiDex.Infrastructure.Data;

public static class DbSeeder
{
    public static async Task SeedAsync(AppDbContext context)
    {
        // 1. Usuarios por defecto si no existen
        if (!await context.Users.AnyAsync())
        {
            var adminUser = new User
            {
                Email = "admin@frutidex.com",
                DisplayName = "Administrador FrutiDex",
                PasswordHash = BCrypt.Net.BCrypt.HashPassword("Admin123!"),
                Role = UserRole.Admin,
                CreatedAt = DateTime.UtcNow,
                UpdatedAt = DateTime.UtcNow
            };

            var demoUser = new User
            {
                Email = "demo@frutidex.com",
                DisplayName = "Productor Agrícola Demo",
                PasswordHash = BCrypt.Net.BCrypt.HashPassword("User123!"),
                Role = UserRole.User,
                CreatedAt = DateTime.UtcNow,
                UpdatedAt = DateTime.UtcNow
            };

            await context.Users.AddRangeAsync(adminUser, demoUser);
            await context.SaveChangesAsync();
        }

        // 2. Catálogo Global de Especies y Variedades (24 especies, 66 variedades y 331 ventanas de cosecha)
        var varietyCount = await context.Varieties.CountAsync();
        var windowCount = await context.HarvestWindows.CountAsync();
        if (varietyCount < 66 || windowCount < 325)
        {
            var jsonPath = FindCatalogJsonPath();
            if (File.Exists(jsonPath))
            {
                // Limpiar catálogo anterior si existe
                if (varietyCount > 0)
                {
                    context.HarvestWindows.RemoveRange(context.HarvestWindows);
                    context.VarietyTranslations.RemoveRange(context.VarietyTranslations);
                    context.Varieties.RemoveRange(context.Varieties);
                    context.SpeciesTranslations.RemoveRange(context.SpeciesTranslations);
                    context.Species.RemoveRange(context.Species);
                    await context.SaveChangesAsync();
                }

                var jsonText = await File.ReadAllTextAsync(jsonPath);
                var doc = JsonNode.Parse(jsonText);
                var speciesArray = doc?["species"]?.AsArray();

                if (speciesArray != null)
                {
                    var now = DateTime.UtcNow;
                    var speciesList = new List<Species>();

                    foreach (var spNode in speciesArray)
                    {
                        var species = new Species
                        {
                            ScientificName = spNode?["scientificName"]?.GetValue<string>(),
                            IconName = spNode?["iconName"]?.GetValue<string>(),
                            ImageUrl = spNode?["imageUrl"]?.GetValue<string>(),
                            CreatedAt = now,
                            UpdatedAt = now,
                            Translations = new List<SpeciesTranslation>(),
                            Varieties = new List<Variety>()
                        };

                        var translationsObj = spNode?["translations"]?.AsObject();
                        if (translationsObj != null)
                        {
                            foreach (var (lang, tNode) in translationsObj)
                            {
                                species.Translations.Add(new SpeciesTranslation
                                {
                                    LanguageCode = lang,
                                    CommonName = tNode?["commonName"]?.GetValue<string>() ?? "Fruta",
                                    Description = tNode?["description"]?.GetValue<string>()
                                });
                            }
                        }

                        var varietiesArray = spNode?["varieties"]?.AsArray();
                        if (varietiesArray != null)
                        {
                            foreach (var vNode in varietiesArray)
                            {
                                var variety = new Variety
                                {
                                    Name = vNode?["name"]?.GetValue<string>() ?? "Variedad",
                                    BreederOrigin = vNode?["breederOrigin"]?.GetValue<string>(),
                                    BrixMin = vNode?["brixMin"]?.GetValue<double>(),
                                    BrixMax = vNode?["brixMax"]?.GetValue<double>(),
                                    AcidityLevel = vNode?["acidityLevel"]?.GetValue<double>(),
                                    CaliberStandard = vNode?["caliberStandard"]?.GetValue<string>(),
                                    HexColorSample = vNode?["hexColorSample"]?.GetValue<string>(),
                                    ImageUrl = vNode?["imageUrl"]?.GetValue<string>(),
                                    CreatedAt = now,
                                    UpdatedAt = now,
                                    Translations = new List<VarietyTranslation>(),
                                    HarvestWindows = new List<HarvestWindow>()
                                };

                                var varTransObj = vNode?["translations"]?.AsObject();
                                if (varTransObj != null)
                                {
                                    foreach (var (lang, vtNode) in varTransObj)
                                    {
                                        variety.Translations.Add(new VarietyTranslation
                                        {
                                            LanguageCode = lang,
                                            Description = vtNode?["description"]?.GetValue<string>(),
                                            SkinColorDescription = vtNode?["skinColorDescription"]?.GetValue<string>()
                                        });
                                    }
                                }

                                var hwArray = vNode?["harvestWindows"]?.AsArray();
                                if (hwArray != null)
                                {
                                    foreach (var hwNode in hwArray)
                                    {
                                        var hemiVal = hwNode?["hemisphere"]?.GetValue<int>() ?? 1;
                                        variety.HarvestWindows.Add(new HarvestWindow
                                        {
                                            StartWeek = hwNode?["startWeek"]?.GetValue<int>() ?? 1,
                                            EndWeek = hwNode?["endWeek"]?.GetValue<int>() ?? 52,
                                            Hemisphere = hemiVal == 2 ? Hemisphere.North : Hemisphere.South,
                                            Country = hwNode?["country"]?.GetValue<string>() ?? "Chile",
                                            RegionName = hwNode?["regionName"]?.GetValue<string>()
                                        });
                                    }
                                }

                                species.Varieties.Add(variety);
                            }
                        }

                        speciesList.Add(species);
                    }

                    await context.Species.AddRangeAsync(speciesList);
                    await context.SaveChangesAsync();
                }
            }
        }
    }

    private static string FindCatalogJsonPath()
    {
        var direct = Path.Combine(Directory.GetCurrentDirectory(), "data", "global_varieties_catalog.json");
        if (File.Exists(direct)) return direct;

        var dir = new DirectoryInfo(Directory.GetCurrentDirectory());
        while (dir != null)
        {
            var candidate = Path.Combine(dir.FullName, "data", "global_varieties_catalog.json");
            if (File.Exists(candidate)) return candidate;
            dir = dir.Parent;
        }

        return direct;
    }
}
