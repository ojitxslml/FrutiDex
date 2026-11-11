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

        // 2. Catálogo de Especies y Variedades si no existen
        if (!await context.Species.AnyAsync())
        {
            // --- ESPECIE 1: CEREZA ---
            var cherry = new Species
            {
                ScientificName = "Prunus avium",
                IconName = "cherry",
                CreatedAt = DateTime.UtcNow,
                UpdatedAt = DateTime.UtcNow,
                Translations = new List<SpeciesTranslation>
                {
                    new()
                    {
                        LanguageCode = "es",
                        CommonName = "Cereza",
                        Description = "Fruto carnoso de carozo, de color rojo oscuro a caoba, alta demanda de exportación."
                    },
                    new()
                    {
                        LanguageCode = "en",
                        CommonName = "Sweet Cherry",
                        Description = "Fleshy stone fruit, deep red to dark mahogany, premium export crop."
                    }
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
                            new()
                            {
                                LanguageCode = "es",
                                Description = "Variedad temprana muy codiciada para los envíos aéreos iniciales. Pulpa firme y sabor suave.",
                                SkinColorDescription = "Rojo caoba brillante"
                            },
                            new()
                            {
                                LanguageCode = "en",
                                Description = "Early variety highly coveted for opening air-freight markets. Firm flesh and mild flavor.",
                                SkinColorDescription = "Bright mahogany red"
                            }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new()
                            {
                                StartWeek = 47,
                                EndWeek = 49,
                                Hemisphere = Hemisphere.South,
                                RegionName = "Valle Central, Chile"
                            }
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
                            new()
                            {
                                LanguageCode = "es",
                                Description = "Variedad autofértil de enorme productividad. Fruto grande, firme y resistente a la partidura por lluvia.",
                                SkinColorDescription = "Rojo oscuro purpúreo"
                            },
                            new()
                            {
                                LanguageCode = "en",
                                Description = "Self-fertile variety with high yields. Large, firm fruit with high resistance to rain cracking.",
                                SkinColorDescription = "Dark purple red"
                            }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new()
                            {
                                StartWeek = 50,
                                EndWeek = 52,
                                Hemisphere = Hemisphere.South,
                                RegionName = "Valle de Curicó, Chile"
                            }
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
                            new()
                            {
                                LanguageCode = "es",
                                Description = "Variedad tardía de excelente calidad poscosecha para largos viajes marítimos. Pedúnculo largo y firme.",
                                SkinColorDescription = "Rojo caoba muy oscuro"
                            },
                            new()
                            {
                                LanguageCode = "en",
                                Description = "Late-season variety outstanding for prolonged ocean shipping. Long, firm stem.",
                                SkinColorDescription = "Very dark mahogany"
                            }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new()
                            {
                                StartWeek = 52,
                                EndWeek = 2,
                                Hemisphere = Hemisphere.South,
                                RegionName = "Región de Los Lagos / Osorno"
                            }
                        }
                    }
                }
            };

            // --- ESPECIE 2: MANZANA ---
            var apple = new Species
            {
                ScientificName = "Malus domestica",
                IconName = "apple",
                CreatedAt = DateTime.UtcNow,
                UpdatedAt = DateTime.UtcNow,
                Translations = new List<SpeciesTranslation>
                {
                    new()
                    {
                        LanguageCode = "es",
                        CommonName = "Manzana",
                        Description = "Fruta pomácea de gran versatilidad agronómica y prolongada capacidad de almacenaje."
                    },
                    new()
                    {
                        LanguageCode = "en",
                        CommonName = "Apple",
                        Description = "Pome fruit known for versatile cultivation and extended cold storage capability."
                    }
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
                            new()
                            {
                                LanguageCode = "es",
                                Description = "Manzana bicolor dulce y aromática. Pulpa densa, muy jugosa y crujiente al morder.",
                                SkinColorDescription = "Estrías rojas sobre fondo amarillo"
                            },
                            new()
                            {
                                LanguageCode = "en",
                                Description = "Sweet and aromatic bi-colored apple. Dense, highly juicy and crisp texture.",
                                SkinColorDescription = "Red stripes over yellow background"
                            }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new()
                            {
                                StartWeek = 6,
                                EndWeek = 9,
                                Hemisphere = Hemisphere.South,
                                RegionName = "Valle del Maule, Chile"
                            }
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
                            new()
                            {
                                LanguageCode = "es",
                                Description = "Distinguida por su rubor rosado sobre piel verde-amarilla. Gran balance azúcar-acidez.",
                                SkinColorDescription = "Rosa intenso / ruborizado"
                            },
                            new()
                            {
                                LanguageCode = "en",
                                Description = "Known for its distinct pink blush over green-yellow skin. Outstanding sugar-acid balance.",
                                SkinColorDescription = "Deep pink blush"
                            }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new()
                            {
                                StartWeek = 15,
                                EndWeek = 18,
                                Hemisphere = Hemisphere.South,
                                RegionName = "Región de O'Higgins, Chile"
                            }
                        }
                    }
                }
            };

            // --- ESPECIE 3: UVA DE MESA ---
            var grape = new Species
            {
                ScientificName = "Vitis vinifera",
                IconName = "grape",
                CreatedAt = DateTime.UtcNow,
                UpdatedAt = DateTime.UtcNow,
                Translations = new List<SpeciesTranslation>
                {
                    new()
                    {
                        LanguageCode = "es",
                        CommonName = "Uva de Mesa",
                        Description = "Baya agrupada en racimos carnosos, altamente seleccionada por crocancia y ausencia de semillas."
                    },
                    new()
                    {
                        LanguageCode = "en",
                        CommonName = "Table Grape",
                        Description = "Clustered berries bred specifically for crunchiness and seedlessness."
                    }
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
                            new()
                            {
                                LanguageCode = "es",
                                Description = "Uva roja apirena tardía. Bayas elípticas de pulpa crujiente y excelente tenacidad de pedicelo.",
                                SkinColorDescription = "Rojo carmesí brillante"
                            },
                            new()
                            {
                                LanguageCode = "en",
                                Description = "Late season seedless red grape. Elongated berries with crunchy flesh and strong pedicel attachment.",
                                SkinColorDescription = "Bright crimson red"
                            }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new()
                            {
                                StartWeek = 8,
                                EndWeek = 13,
                                Hemisphere = Hemisphere.South,
                                RegionName = "Valle de Aconcagua, Chile"
                            }
                        }
                    }
                }
            };

            // --- ESPECIE 4: ARÁNDANO ---
            var blueberry = new Species
            {
                ScientificName = "Vaccinium corymbosum",
                IconName = "blueberry",
                CreatedAt = DateTime.UtcNow,
                UpdatedAt = DateTime.UtcNow,
                Translations = new List<SpeciesTranslation>
                {
                    new()
                    {
                        LanguageCode = "es",
                        CommonName = "Arándano",
                        Description = "Baya azul oscura de alto contenido antioxidante, demanda global constante."
                    },
                    new()
                    {
                        LanguageCode = "en",
                        CommonName = "Blueberry",
                        Description = "Dark blue antioxidant-rich superfruit with sustained global market demand."
                    }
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
                            new()
                            {
                                LanguageCode = "es",
                                Description = "Variedad estándar temprana de arándano alto. Frutos de calibre uniforme, pruina clara y cicatriz pequeña.",
                                SkinColorDescription = "Azul claro con abundante pruina"
                            },
                            new()
                            {
                                LanguageCode = "en",
                                Description = "Standard early highbush blueberry. Uniform berry size, light blue bloom and small dry picking scar.",
                                SkinColorDescription = "Light blue with heavy wax bloom"
                            }
                        },
                        HarvestWindows = new List<HarvestWindow>
                        {
                            new()
                            {
                                StartWeek = 46,
                                EndWeek = 49,
                                Hemisphere = Hemisphere.South,
                                RegionName = "Centro-Sur de Chile"
                            }
                        }
                    }
                }
            };

            await context.Species.AddRangeAsync(cherry, apple, grape, blueberry);
            await context.SaveChangesAsync();
        }
    }
}

