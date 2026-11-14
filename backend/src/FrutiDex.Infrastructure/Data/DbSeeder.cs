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

        // 2. Catálogo Global de Especies y Variedades si no existen o no tienen soporte multi-país
        var hasAvocado = await context.Species.AnyAsync(s => s.ScientificName == "Persea americana");
        if (!hasAvocado)
        {
            // Limpiar catálogo previo para insertar la versión global completa
            if (await context.Species.AnyAsync())
            {
                context.HarvestWindows.RemoveRange(context.HarvestWindows);
                context.VarietyTranslations.RemoveRange(context.VarietyTranslations);
                context.Varieties.RemoveRange(context.Varieties);
                context.SpeciesTranslations.RemoveRange(context.SpeciesTranslations);
                context.Species.RemoveRange(context.Species);
                await context.SaveChangesAsync();
            }

            var now = DateTime.UtcNow;

            // --- ESPECIE 1: CEREZA ---
            var cherry = new Species
            {
                ScientificName = "Prunus avium",
                IconName = "cherry",
                CreatedAt = now,
                UpdatedAt = now,
                Translations = new List<SpeciesTranslation>
                {
                    new() { LanguageCode = "es", CommonName = "Cereza", Description = "Fruto carnoso de carozo, de color rojo oscuro a caoba, alta demanda de exportación." },
                    new() { LanguageCode = "en", CommonName = "Sweet Cherry", Description = "Fleshy stone fruit, deep red to dark mahogany, premium export crop." }
                },
                Varieties = new List<Variety>
                {
                    new()
                    {
                        Name = "Santina",
                        BreederOrigin = "Canadá (Summerland)",
                        BrixMin = 17.0,
                        BrixMax = 21.0,
                        AcidityLevel = 7.2,
                        CaliberStandard = "28-30mm",
                        HexColorSample = "#5C061C",
                        ImageUrl = "https://images.unsplash.com/photo-1528825871115-3581a5387919",
                        Translations = new List<VarietyTranslation>
                        {
                            new() { LanguageCode = "es", Description = "Variedad temprana muy codiciada para los envíos aéreos iniciales. Pulpa firme y sabor suave.", SkinColorDescription = "Rojo caoba brillante" },
                            new() { LanguageCode = "en", Description = "Early variety highly coveted for opening air-freight markets. Firm flesh and mild flavor.", SkinColorDescription = "Bright mahogany red" }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new() { StartWeek = 47, EndWeek = 49, Hemisphere = Hemisphere.South, Country = "Chile", RegionName = "Valle Central (O'Higgins y Maule)" },
                            new() { StartWeek = 20, EndWeek = 22, Hemisphere = Hemisphere.North, Country = "España", RegionName = "Valle del Jerte (Extremadura)" },
                            new() { StartWeek = 48, EndWeek = 50, Hemisphere = Hemisphere.South, Country = "Argentina", RegionName = "Mendoza y Valle de Uco" }
                        }
                    },
                    new()
                    {
                        Name = "Lapins",
                        BreederOrigin = "Canadá (Summerland)",
                        BrixMin = 18.0,
                        BrixMax = 22.0,
                        AcidityLevel = 8.0,
                        CaliberStandard = "28-32mm",
                        HexColorSample = "#4A0413",
                        ImageUrl = "https://images.unsplash.com/photo-1559181567-c3190ca9959b",
                        Translations = new List<VarietyTranslation>
                        {
                            new() { LanguageCode = "es", Description = "Variedad autofértil de enorme productividad. Fruto grande, firme y resistente a la partidura por lluvia.", SkinColorDescription = "Rojo oscuro purpúreo" },
                            new() { LanguageCode = "en", Description = "Self-fertile variety with high yields. Large, firm fruit with high resistance to rain cracking.", SkinColorDescription = "Dark purple red" }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new() { StartWeek = 50, EndWeek = 52, Hemisphere = Hemisphere.South, Country = "Chile", RegionName = "Valle de Curicó y Maule" },
                            new() { StartWeek = 23, EndWeek = 25, Hemisphere = Hemisphere.North, Country = "España", RegionName = "Zaragoza y Valle del Ebro" },
                            new() { StartWeek = 51, EndWeek = 1, Hemisphere = Hemisphere.South, Country = "Argentina", RegionName = "Valle de Uco y Neuquén" },
                            new() { StartWeek = 25, EndWeek = 28, Hemisphere = Hemisphere.North, Country = "Estados Unidos", RegionName = "Yakima Valley (Washington)" }
                        }
                    },
                    new()
                    {
                        Name = "Regina",
                        BreederOrigin = "Alemania (Jork)",
                        BrixMin = 19.0,
                        BrixMax = 23.0,
                        AcidityLevel = 8.5,
                        CaliberStandard = "28-32mm",
                        HexColorSample = "#3F0310",
                        ImageUrl = "https://images.unsplash.com/photo-1528825871115-3581a5387919",
                        Translations = new List<VarietyTranslation>
                        {
                            new() { LanguageCode = "es", Description = "Variedad tardía de excelente calidad poscosecha para largos viajes marítimos. Pedúnculo largo y firme.", SkinColorDescription = "Rojo caoba muy oscuro" },
                            new() { LanguageCode = "en", Description = "Late-season variety outstanding for prolonged ocean shipping. Long, firm stem.", SkinColorDescription = "Very dark mahogany" }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new() { StartWeek = 52, EndWeek = 2, Hemisphere = Hemisphere.South, Country = "Chile", RegionName = "Región de Los Lagos (Osorno)" },
                            new() { StartWeek = 25, EndWeek = 28, Hemisphere = Hemisphere.North, Country = "España", RegionName = "Lleida y El Bierzo" },
                            new() { StartWeek = 27, EndWeek = 30, Hemisphere = Hemisphere.North, Country = "Estados Unidos", RegionName = "Hood River (Oregon) y Wenatchee (WA)" }
                        }
                    },
                    new()
                    {
                        Name = "Bing",
                        BreederOrigin = "EE.UU. (Oregon)",
                        BrixMin = 18.0,
                        BrixMax = 22.0,
                        AcidityLevel = 7.8,
                        CaliberStandard = "26-30mm",
                        HexColorSample = "#460010",
                        ImageUrl = "https://images.unsplash.com/photo-1559181567-c3190ca9959b",
                        Translations = new List<VarietyTranslation>
                        {
                            new() { LanguageCode = "es", Description = "El clásico histórico de cerezas de exportación. Pulpa firme, crocante y muy dulce.", SkinColorDescription = "Granate oscuro a negro" },
                            new() { LanguageCode = "en", Description = "The historic benchmark for sweet cherries. Extremely firm, crunchy, and richly sweet.", SkinColorDescription = "Dark garnet to near black" }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new() { StartWeek = 23, EndWeek = 26, Hemisphere = Hemisphere.North, Country = "Estados Unidos", RegionName = "San Joaquin Valley CA y Yakima WA" },
                            new() { StartWeek = 49, EndWeek = 51, Hemisphere = Hemisphere.South, Country = "Chile", RegionName = "Rancagua y O'Higgins" },
                            new() { StartWeek = 49, EndWeek = 52, Hemisphere = Hemisphere.South, Country = "Argentina", RegionName = "Mendoza y Alto Valle" }
                        }
                    }
                }
            };

            // --- ESPECIE 2: MANZANA ---
            var apple = new Species
            {
                ScientificName = "Malus domestica",
                IconName = "apple",
                CreatedAt = now,
                UpdatedAt = now,
                Translations = new List<SpeciesTranslation>
                {
                    new() { LanguageCode = "es", CommonName = "Manzana", Description = "Fruta pomácea de gran versatilidad agronómica y prolongada capacidad de almacenaje." },
                    new() { LanguageCode = "en", CommonName = "Apple", Description = "Pome fruit known for versatile cultivation and extended cold storage capability." }
                },
                Varieties = new List<Variety>
                {
                    new()
                    {
                        Name = "Royal Gala",
                        BreederOrigin = "Nueva Zelanda",
                        BrixMin = 12.0,
                        BrixMax = 15.0,
                        AcidityLevel = 4.5,
                        CaliberStandard = "75-80mm",
                        HexColorSample = "#DE3831",
                        ImageUrl = "https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6",
                        Translations = new List<VarietyTranslation>
                        {
                            new() { LanguageCode = "es", Description = "Manzana bicolor dulce y aromática. Pulpa densa, muy jugosa y crujiente al morder.", SkinColorDescription = "Estrías rojas sobre fondo amarillo" },
                            new() { LanguageCode = "en", Description = "Sweet and aromatic bi-colored apple. Dense, highly juicy and crisp texture.", SkinColorDescription = "Red stripes over yellow background" }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new() { StartWeek = 6, EndWeek = 9, Hemisphere = Hemisphere.South, Country = "Chile", RegionName = "Valle del Maule" },
                            new() { StartWeek = 32, EndWeek = 35, Hemisphere = Hemisphere.North, Country = "España", RegionName = "Girona (Cataluña)" },
                            new() { StartWeek = 4, EndWeek = 8, Hemisphere = Hemisphere.South, Country = "Argentina", RegionName = "Alto Valle de Río Negro" },
                            new() { StartWeek = 33, EndWeek = 37, Hemisphere = Hemisphere.North, Country = "Estados Unidos", RegionName = "Wenatchee y Yakima (WA)" }
                        }
                    },
                    new()
                    {
                        Name = "Cripps Pink (Pink Lady)",
                        BreederOrigin = "Australia",
                        BrixMin = 13.5,
                        BrixMax = 16.0,
                        AcidityLevel = 6.0,
                        CaliberStandard = "70-80mm",
                        HexColorSample = "#E86D82",
                        ImageUrl = "https://images.unsplash.com/photo-1619546813926-a78fa6372cd2",
                        Translations = new List<VarietyTranslation>
                        {
                            new() { LanguageCode = "es", Description = "Distinguida por su rubor rosado sobre piel verde-amarilla. Gran balance azúcar-acidez.", SkinColorDescription = "Rosa intenso / ruborizado" },
                            new() { LanguageCode = "en", Description = "Known for its distinct pink blush over green-yellow skin. Outstanding sugar-acid balance.", SkinColorDescription = "Deep pink blush" }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new() { StartWeek = 15, EndWeek = 18, Hemisphere = Hemisphere.South, Country = "Chile", RegionName = "Región de O'Higgins y Maule" },
                            new() { StartWeek = 43, EndWeek = 46, Hemisphere = Hemisphere.North, Country = "España", RegionName = "Lleida (Cataluña)" },
                            new() { StartWeek = 14, EndWeek = 17, Hemisphere = Hemisphere.South, Country = "Argentina", RegionName = "Río Negro y Neuquén" },
                            new() { StartWeek = 42, EndWeek = 46, Hemisphere = Hemisphere.North, Country = "Estados Unidos", RegionName = "Columbia Basin (Washington)" }
                        }
                    }
                }
            };

            // --- ESPECIE 3: UVA DE MESA ---
            var grape = new Species
            {
                ScientificName = "Vitis vinifera",
                IconName = "grape",
                CreatedAt = now,
                UpdatedAt = now,
                Translations = new List<SpeciesTranslation>
                {
                    new() { LanguageCode = "es", CommonName = "Uva de Mesa", Description = "Baya agrupada en racimos carnosos, altamente seleccionada por crocancia y ausencia de semillas." },
                    new() { LanguageCode = "en", CommonName = "Table Grape", Description = "Clustered berries bred specifically for crunchiness and seedlessness." }
                },
                Varieties = new List<Variety>
                {
                    new()
                    {
                        Name = "Crimson Seedless",
                        BreederOrigin = "EE.UU. (USDA Fresno)",
                        BrixMin = 18.0,
                        BrixMax = 21.0,
                        AcidityLevel = 5.0,
                        CaliberStandard = "18-22mm",
                        HexColorSample = "#A32842",
                        ImageUrl = "https://images.unsplash.com/photo-1537640538966-79f369143f8f",
                        Translations = new List<VarietyTranslation>
                        {
                            new() { LanguageCode = "es", Description = "Uva roja apirena tardía. Bayas elípticas de pulpa crujiente y excelente tenacidad de pedicelo.", SkinColorDescription = "Rojo carmesí brillante" },
                            new() { LanguageCode = "en", Description = "Late season seedless red grape. Elongated berries with crunchy flesh and strong pedicel attachment.", SkinColorDescription = "Bright crimson red" }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new() { StartWeek = 8, EndWeek = 13, Hemisphere = Hemisphere.South, Country = "Chile", RegionName = "Valle de Aconcagua" },
                            new() { StartWeek = 44, EndWeek = 50, Hemisphere = Hemisphere.South, Country = "Perú", RegionName = "Valle de Ica" },
                            new() { StartWeek = 35, EndWeek = 41, Hemisphere = Hemisphere.North, Country = "España", RegionName = "Región de Murcia" },
                            new() { StartWeek = 34, EndWeek = 42, Hemisphere = Hemisphere.North, Country = "Estados Unidos", RegionName = "San Joaquin Valley (California)" }
                        }
                    },
                    new()
                    {
                        Name = "Sweet Globe",
                        BreederOrigin = "EE.UU. (IFG)",
                        BrixMin = 18.0,
                        BrixMax = 22.0,
                        AcidityLevel = 4.5,
                        CaliberStandard = "22-26mm",
                        HexColorSample = "#8EB021",
                        ImageUrl = "https://images.unsplash.com/photo-1596363505729-4190a9506133",
                        Translations = new List<VarietyTranslation>
                        {
                            new() { LanguageCode = "es", Description = "Uva blanca sin semilla de calibre jumbo. Textura extremadamente crocante y sabor muy refrescante.", SkinColorDescription = "Verde claro brillante" },
                            new() { LanguageCode = "en", Description = "Jumbo seedless green grape. Exceptionally crunchy texture and highly refreshing flavor.", SkinColorDescription = "Bright light green" }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new() { StartWeek = 40, EndWeek = 48, Hemisphere = Hemisphere.South, Country = "Perú", RegionName = "Piura e Ica" },
                            new() { StartWeek = 5, EndWeek = 10, Hemisphere = Hemisphere.South, Country = "Chile", RegionName = "Copiapó y San Felipe" },
                            new() { StartWeek = 32, EndWeek = 38, Hemisphere = Hemisphere.North, Country = "España", RegionName = "Alicante y Murcia" }
                        }
                    }
                }
            };

            // --- ESPECIE 4: ARÁNDANO ---
            var blueberry = new Species
            {
                ScientificName = "Vaccinium corymbosum",
                IconName = "blueberry",
                CreatedAt = now,
                UpdatedAt = now,
                Translations = new List<SpeciesTranslation>
                {
                    new() { LanguageCode = "es", CommonName = "Arándano", Description = "Baya azul oscura de alto contenido antioxidante, demanda global constante." },
                    new() { LanguageCode = "en", CommonName = "Blueberry", Description = "Dark blue antioxidant-rich superfruit with sustained global market demand." }
                },
                Varieties = new List<Variety>
                {
                    new()
                    {
                        Name = "Duke",
                        BreederOrigin = "EE.UU. (USDA Beltsville)",
                        BrixMin = 12.0,
                        BrixMax = 14.5,
                        AcidityLevel = 6.5,
                        CaliberStandard = "16-20mm",
                        HexColorSample = "#2B3A67",
                        ImageUrl = "https://images.unsplash.com/photo-1498557850523-fd3d118b962e",
                        Translations = new List<VarietyTranslation>
                        {
                            new() { LanguageCode = "es", Description = "Variedad estándar temprana de arándano alto. Frutos de calibre uniforme, pruina clara y cicatriz pequeña.", SkinColorDescription = "Azul claro con abundante pruina" },
                            new() { LanguageCode = "en", Description = "Standard early highbush blueberry. Uniform berry size, light blue bloom and small dry picking scar.", SkinColorDescription = "Light blue with heavy wax bloom" }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new() { StartWeek = 46, EndWeek = 49, Hemisphere = Hemisphere.South, Country = "Chile", RegionName = "Centro-Sur (Ñuble y Biobío)" },
                            new() { StartWeek = 32, EndWeek = 40, Hemisphere = Hemisphere.South, Country = "Perú", RegionName = "La Libertad (Trujillo y Chao)" },
                            new() { StartWeek = 18, EndWeek = 23, Hemisphere = Hemisphere.North, Country = "España", RegionName = "Huelva (Andalucía)" },
                            new() { StartWeek = 26, EndWeek = 30, Hemisphere = Hemisphere.North, Country = "Estados Unidos", RegionName = "Willamette Valley (Oregon)" }
                        }
                    },
                    new()
                    {
                        Name = "Legacy",
                        BreederOrigin = "EE.UU. (USDA)",
                        BrixMin = 13.0,
                        BrixMax = 16.0,
                        AcidityLevel = 5.8,
                        CaliberStandard = "16-19mm",
                        HexColorSample = "#1F2D52",
                        ImageUrl = "https://images.unsplash.com/photo-1509223197845-458d87318791",
                        Translations = new List<VarietyTranslation>
                        {
                            new() { LanguageCode = "es", Description = "Gran productividad y excepcional sabor dulce y aromático. Excelente firmeza de poscosecha.", SkinColorDescription = "Azul medio con pruina persistente" },
                            new() { LanguageCode = "en", Description = "High yielding with exceptional sweet and aromatic flavor. Superior post-harvest firmness.", SkinColorDescription = "Medium blue with persistent bloom" }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new() { StartWeek = 50, EndWeek = 2, Hemisphere = Hemisphere.South, Country = "Chile", RegionName = "Maule, Ñuble y La Araucanía" },
                            new() { StartWeek = 40, EndWeek = 46, Hemisphere = Hemisphere.South, Country = "Argentina", RegionName = "Concordia (Entre Ríos) y Tucumán" },
                            new() { StartWeek = 28, EndWeek = 32, Hemisphere = Hemisphere.North, Country = "Estados Unidos", RegionName = "Hammonton (New Jersey) y Michigan" }
                        }
                    }
                }
            };

            // --- ESPECIE 5: PALTA / AGUACATE (FAO Crop ID: 0020) ---
            var avocado = new Species
            {
                ScientificName = "Persea americana",
                IconName = "avocado",
                CreatedAt = now,
                UpdatedAt = now,
                Translations = new List<SpeciesTranslation>
                {
                    new() { LanguageCode = "es", CommonName = "Palta / Aguacate", Description = "Fruto oleaginoso subtropical con pulpa cremosa y grasas saludables monoinsaturadas." },
                    new() { LanguageCode = "en", CommonName = "Avocado", Description = "Subtropical oil-rich fruit with creamy texture and healthy monounsaturated fats." }
                },
                Varieties = new List<Variety>
                {
                    new()
                    {
                        Name = "Hass",
                        BreederOrigin = "EE.UU. (Rudolph Hass, California)",
                        BrixMin = 22.0,
                        BrixMax = 28.0,
                        AcidityLevel = 1.2,
                        CaliberStandard = "Calibre 12-24 (170-260g)",
                        HexColorSample = "#384E29",
                        ImageUrl = "https://images.unsplash.com/photo-1523049673857-eb18f1d7b578",
                        Translations = new List<VarietyTranslation>
                        {
                            new() { LanguageCode = "es", Description = "La variedad reina del comercio mundial. Piel rugosa que vira a negro al madurar. Pulpa untuosa de alto contenido de aceite.", SkinColorDescription = "Verde oscuro rugoso que pasa a violáceo negro" },
                            new() { LanguageCode = "en", Description = "The dominant commercial avocado worldwide. Pebbly skin that turns purple-black when ripe. Creamy high-oil flesh.", SkinColorDescription = "Rough dark green turning to purplish black" }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new() { StartWeek = 32, EndWeek = 48, Hemisphere = Hemisphere.South, Country = "Chile", RegionName = "Valle de Petorca y Quillota" },
                            new() { StartWeek = 16, EndWeek = 34, Hemisphere = Hemisphere.South, Country = "Perú", RegionName = "La Libertad, Ica y Lima" },
                            new() { StartWeek = 48, EndWeek = 16, Hemisphere = Hemisphere.North, Country = "España", RegionName = "La Axarquía (Málaga y Granada)" },
                            new() { StartWeek = 14, EndWeek = 36, Hemisphere = Hemisphere.North, Country = "Estados Unidos", RegionName = "San Diego y Ventura (California)" }
                        }
                    }
                }
            };

            await context.Species.AddRangeAsync(cherry, apple, grape, blueberry, avocado);
            await context.SaveChangesAsync();
        }
    }
}
