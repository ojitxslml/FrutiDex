import json
import re

# Additional harvest windows to enrich the global catalog
ADDITIONAL_HARVEST_WINDOWS = {
    # 1. CEREZA
    ("Cereza", "Brooks"): [
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 46, "endWeek": 49, "regionName": "Mendoza (Valle de Uco)"}
    ],
    ("Cereza", "Santina"): [
        {"country": "Turquía", "countryCode": "TR", "hemisphere": 2, "startWeek": 22, "endWeek": 25, "regionName": "Esmirna y Manisa"}
    ],
    ("Cereza", "Lapins"): [
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 22, "endWeek": 26, "regionName": "Puglia (Turi) y Módena (Vignola)"},
        {"country": "Australia", "countryCode": "AU", "hemisphere": 1, "startWeek": 51, "endWeek": 4, "regionName": "Tasmania (Huon Valley)"},
        {"country": "Nueva Zelanda", "countryCode": "NZ", "hemisphere": 1, "startWeek": 51, "endWeek": 4, "regionName": "Central Otago (Cromwell)"}
    ],
    ("Cereza", "Regina"): [
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 52, "endWeek": 4, "regionName": "Los Antiguos (Santa Cruz) y Valle de Uco"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 24, "endWeek": 28, "regionName": "Trentino-Alto Adige"}
    ],

    # 2. MANZANA
    ("Manzana", "Royal Gala"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 32, "endWeek": 38, "regionName": "Cuauhtémoc y Bachíniva (Chihuahua)"},
        {"country": "Brasil", "countryCode": "BR", "hemisphere": 1, "startWeek": 4, "endWeek": 9, "regionName": "São Joaquim (SC) y Vacaria (RS)"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 33, "endWeek": 37, "regionName": "Trentino-Alto Adige (Tirol del Sur)"},
        {"country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 4, "endWeek": 8, "regionName": "Western Cape (Ceres y Elgin)"},
        {"country": "Francia", "countryCode": "FR", "hemisphere": 2, "startWeek": 33, "endWeek": 37, "regionName": "Valle del Loira y Provenza"},
        {"country": "Australia", "countryCode": "AU", "hemisphere": 1, "startWeek": 6, "endWeek": 10, "regionName": "Victoria (Goulburn Valley)"},
        {"country": "Nueva Zelanda", "countryCode": "NZ", "hemisphere": 1, "startWeek": 7, "endWeek": 12, "regionName": "Hawke's Bay"}
    ],
    ("Manzana", "Cripps Pink (Pink Lady)"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 38, "endWeek": 44, "regionName": "Chihuahua (Cuauhtémoc y Namiquipa)"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 42, "endWeek": 46, "regionName": "Alto Adige y Trentino"},
        {"country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 15, "endWeek": 19, "regionName": "Ceres (Western Cape)"},
        {"country": "Francia", "countryCode": "FR", "hemisphere": 2, "startWeek": 43, "endWeek": 47, "regionName": "Sureste y Valle del Ródano"}
    ],
    ("Manzana", "Fuji"): [
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 10, "endWeek": 14, "regionName": "Alto Valle de Río Negro"},
        {"country": "Brasil", "countryCode": "BR", "hemisphere": 1, "startWeek": 12, "endWeek": 16, "regionName": "São Joaquim (Santa Catarina)"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 39, "endWeek": 43, "regionName": "Alto Adige y Véneto"},
        {"country": "Nueva Zelanda", "countryCode": "NZ", "hemisphere": 1, "startWeek": 12, "endWeek": 16, "regionName": "Nelson y Hawke's Bay"}
    ],
    ("Manzana", "Granny Smith"): [
        {"country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 10, "endWeek": 14, "regionName": "Elgin (Western Cape)"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 38, "endWeek": 42, "regionName": "Trentino"},
        {"country": "Australia", "countryCode": "AU", "hemisphere": 1, "startWeek": 10, "endWeek": 14, "regionName": "New South Wales (Orange y Batlow)"}
    ],

    # 3. UVA DE MESA
    ("Uva de Mesa", "Flame Seedless"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 19, "endWeek": 25, "regionName": "Hermosillo, Pesqueira y Caborca (Sonora)"},
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 48, "endWeek": 4, "regionName": "San Juan (Valle de Tulum)"},
        {"country": "Brasil", "countryCode": "BR", "hemisphere": 1, "startWeek": 36, "endWeek": 48, "regionName": "Valle del São Francisco (Petrolina)"},
        {"country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 48, "endWeek": 4, "regionName": "Orange River y Hex River Valley"},
        {"country": "Australia", "countryCode": "AU", "hemisphere": 1, "startWeek": 2, "endWeek": 8, "regionName": "Sunraysia (Victoria y Riverland)"}
    ],
    ("Uva de Mesa", "Crimson Seedless"): [
        {"country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 4, "endWeek": 12, "regionName": "Hex River Valley (Western Cape)"}
    ],
    ("Uva de Mesa", "Sweet Globe"): [
        {"country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 2, "endWeek": 8, "regionName": "Western Cape"}
    ],
    ("Uva de Mesa", "Thompson Seedless"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 20, "endWeek": 26, "regionName": "Caborca y Hermosillo (Sonora)"},
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 2, "endWeek": 7, "regionName": "San Juan"},
        {"country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 46, "endWeek": 52, "regionName": "Orange River"}
    ],
    ("Uva de Mesa", "Red Globe"): [
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 5, "endWeek": 11, "regionName": "San Juan y Mendoza"},
        {"country": "Brasil", "countryCode": "BR", "hemisphere": 1, "startWeek": 34, "endWeek": 46, "regionName": "Petrolina (Pernambuco)"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 34, "endWeek": 44, "regionName": "Puglia y Sicilia"},
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 22, "endWeek": 28, "regionName": "Hermosillo (Sonora)"}
    ],

    # 4. ARÁNDANO
    ("Arándano", "Duke"): [
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 40, "endWeek": 45, "regionName": "Entre Ríos (Concordia)"},
        {"country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 38, "endWeek": 46, "regionName": "Western Cape"}
    ],
    ("Arándano", "Ventura"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 40, "endWeek": 18, "regionName": "Jalisco, Michoacán y Sinaloa"}
    ],

    # 5. PALTA / AGUACATE
    ("Palta / Aguacate", "Hass"): [
        {"country": "Brasil", "countryCode": "BR", "hemisphere": 1, "startWeek": 16, "endWeek": 30, "regionName": "São Paulo y Minas Gerais"},
        {"country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 12, "endWeek": 32, "regionName": "Limpopo y Mpumalanga"},
        {"country": "Australia", "countryCode": "AU", "hemisphere": 1, "startWeek": 18, "endWeek": 36, "regionName": "Queensland y Western Australia"},
        {"country": "Nueva Zelanda", "countryCode": "NZ", "hemisphere": 1, "startWeek": 36, "endWeek": 12, "regionName": "Bay of Plenty y Northland"},
        {"country": "Ecuador", "countryCode": "EC", "hemisphere": 1, "startWeek": 32, "endWeek": 48, "regionName": "Pichincha e Imbabura"}
    ],
    ("Palta / Aguacate", "Fuerte"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 20, "endWeek": 36, "regionName": "Puebla (Atlixco) y Michoacán"},
        {"country": "Brasil", "countryCode": "BR", "hemisphere": 1, "startWeek": 12, "endWeek": 22, "regionName": "São Paulo"}
    ],

    # 6. DURAZNO / MELOCOTÓN
    ("Durazno / Melocotón", "Rich Lady"): [
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 48, "endWeek": 3, "regionName": "Mendoza y San Juan"},
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 24, "endWeek": 32, "regionName": "Chihuahua y Zacatecas"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 24, "endWeek": 28, "regionName": "Emilia-Romaña y Campania"}
    ],
    ("Durazno / Melocotón", "Elegant Lady"): [
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 2, "endWeek": 6, "regionName": "Mendoza"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 28, "endWeek": 32, "regionName": "Forlì-Cesena y Véneto"}
    ],
    ("Durazno / Melocotón", "O'Henry"): [
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 6, "endWeek": 10, "regionName": "Mendoza"}
    ],

    # 7. PERA
    ("Pera", "Packham's Triumph"): [
        {"country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 3, "endWeek": 8, "regionName": "Western Cape (Ceres y Elgin)"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 33, "endWeek": 37, "regionName": "Emilia-Romaña"},
        {"country": "Francia", "countryCode": "FR", "hemisphere": 2, "startWeek": 34, "endWeek": 38, "regionName": "Valle del Loira"}
    ],
    ("Pera", "Abate Fetel"): [
        {"country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 4, "endWeek": 9, "regionName": "Ceres (Western Cape)"},
        {"country": "Francia", "countryCode": "FR", "hemisphere": 2, "startWeek": 35, "endWeek": 39, "regionName": "Valle del Ródano"}
    ],
    ("Pera", "D'Anjou"): [
        {"country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 5, "endWeek": 10, "regionName": "Ceres (Western Cape)"}
    ],

    # 8. CIRUELA
    ("Ciruela", "Angeleno"): [
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 6, "endWeek": 11, "regionName": "Mendoza"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 34, "endWeek": 40, "regionName": "Emilia-Romaña"}
    ],
    ("Ciruela", "Black Amber"): [
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 49, "endWeek": 3, "regionName": "Mendoza y Río Negro"}
    ],

    # 9. DAMASCO / ALBARICOQUE
    ("Damasco / Albaricoque", "Castlebrite"): [
        {"country": "Estados Unidos", "countryCode": "US", "hemisphere": 2, "startWeek": 20, "endWeek": 24, "regionName": "Patterson y Fresno (California)"}
    ],
    ("Damasco / Albaricoque", "Colorado"): [
        {"country": "Francia", "countryCode": "FR", "hemisphere": 2, "startWeek": 24, "endWeek": 28, "regionName": "Valle del Ródano y Rosellón"},
        {"country": "Turquía", "countryCode": "TR", "hemisphere": 2, "startWeek": 26, "endWeek": 30, "regionName": "Malatya"}
    ],

    # 10. NARANJA
    ("Naranja", "Valencia Late"): [
        {"country": "Brasil", "countryCode": "BR", "hemisphere": 1, "startWeek": 28, "endWeek": 48, "regionName": "São Paulo (Citrus Belt)"},
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 44, "endWeek": 24, "regionName": "Veracruz y Tamaulipas"},
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 32, "endWeek": 44, "regionName": "Entre Ríos y Corrientes"},
        {"country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 30, "endWeek": 42, "regionName": "Limpopo y Eastern Cape"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 10, "endWeek": 24, "regionName": "Sicilia y Calabria"},
        {"country": "Australia", "countryCode": "AU", "hemisphere": 1, "startWeek": 26, "endWeek": 40, "regionName": "Riverina y Riverland"}
    ],
    ("Naranja", "Navel Late"): [
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 24, "endWeek": 34, "regionName": "San Pedro (Buenos Aires)"},
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 40, "endWeek": 8, "regionName": "Veracruz"},
        {"country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 24, "endWeek": 34, "regionName": "Sundays River Valley"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 46, "endWeek": 12, "regionName": "Sicilia"}
    ],

    # 11. LIMÓN
    ("Limón", "Eureka"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 1, "endWeek": 52, "regionName": "Colima y Michoacán"},
        {"country": "Brasil", "countryCode": "BR", "hemisphere": 1, "startWeek": 1, "endWeek": 52, "regionName": "São Paulo (Bebedouro)"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 1, "endWeek": 52, "regionName": "Sicilia y Campania (Sorrento)"},
        {"country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 16, "endWeek": 36, "regionName": "Eastern Cape (Sundays River)"},
        {"country": "Colombia", "countryCode": "CO", "hemisphere": 2, "startWeek": 1, "endWeek": 52, "regionName": "Santander y Caldas"}
    ],
    ("Limón", "Fino (Primofiori)"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 1, "endWeek": 52, "regionName": "Veracruz (Martínez de la Torre)"},
        {"country": "Perú", "countryCode": "PE", "hemisphere": 1, "startWeek": 1, "endWeek": 52, "regionName": "Piura (Chulucanas y Olmos)"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 42, "endWeek": 20, "regionName": "Sicilia (Siracusa)"}
    ],

    # 12. MANDARINA / CLEMENTINA
    ("Mandarina / Clementina", "W. Murcott (Nadorcott)"): [
        {"country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 26, "endWeek": 36, "regionName": "Western Cape y Citrusdal"},
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 26, "endWeek": 38, "regionName": "Entre Ríos y Salta"},
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 44, "endWeek": 8, "regionName": "Veracruz y Puebla"}
    ],
    ("Mandarina / Clementina", "Tango"): [
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 2, "endWeek": 12, "regionName": "Sicilia y Calabria"}
    ],
    ("Mandarina / Clementina", "Clemenules"): [
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 18, "endWeek": 28, "regionName": "Entre Ríos (Concordia)"},
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 42, "endWeek": 4, "regionName": "Tamaulipas y Nuevo León"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 44, "endWeek": 4, "regionName": "Calabria y Basilicata"}
    ],

    # 13. MANGO
    ("Mango", "Kent"): [
        {"country": "Brasil", "countryCode": "BR", "hemisphere": 1, "startWeek": 36, "endWeek": 50, "regionName": "Bahía (Juazeiro) y Petrolina"},
        {"country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 36, "endWeek": 44, "regionName": "Málaga (Axarquía) y Granada"},
        {"country": "Colombia", "countryCode": "CO", "hemisphere": 2, "startWeek": 44, "endWeek": 4, "regionName": "Tolima y Cundinamarca"},
        {"country": "Ecuador", "countryCode": "EC", "hemisphere": 1, "startWeek": 42, "endWeek": 2, "regionName": "Guayas"}
    ],
    ("Mango", "Tommy Atkins"): [
        {"country": "Brasil", "countryCode": "BR", "hemisphere": 1, "startWeek": 32, "endWeek": 52, "regionName": "Valle del São Francisco (Petrolina)"},
        {"country": "Colombia", "countryCode": "CO", "hemisphere": 2, "startWeek": 18, "endWeek": 34, "regionName": "Tolima y Cundinamarca"},
        {"country": "Ecuador", "countryCode": "EC", "hemisphere": 1, "startWeek": 40, "endWeek": 52, "regionName": "Guayas"}
    ],

    # 14. FRUTILLA / FRESA
    ("Frutilla / Fresa", "San Andreas"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 42, "endWeek": 18, "regionName": "Michoacán (Zamora y Jacona)"},
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 36, "endWeek": 50, "regionName": "Santa Fe (Coronda) y Tucumán (Lules)"}
    ],
    ("Frutilla / Fresa", "Monterey"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 40, "endWeek": 16, "regionName": "Guanajuato (Irapuato)"},
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 34, "endWeek": 48, "regionName": "Buenos Aires (Mar del Plata)"}
    ],

    # 15. PLÁTANO / BANANA
    ("Plátano / Banana", "Cavendish"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 1, "endWeek": 52, "regionName": "Chiapas (Tapachula) y Tabasco (Teapa)"},
        {"country": "Perú", "countryCode": "PE", "hemisphere": 1, "startWeek": 1, "endWeek": 52, "regionName": "Piura (Valle del Chira - Orgánico)"},
        {"country": "Brasil", "countryCode": "BR", "hemisphere": 1, "startWeek": 1, "endWeek": 52, "regionName": "São Paulo (Vale do Ribeira) y Bahía"}
    ],
    ("Plátano / Banana", "Williams"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 1, "endWeek": 52, "regionName": "Chiapas y Veracruz"},
        {"country": "Brasil", "countryCode": "BR", "hemisphere": 1, "startWeek": 1, "endWeek": 52, "regionName": "Santa Catarina y São Paulo"}
    ],

    # 16. PIÑA / ANANÁ
    ("Piña / Ananá", "MD-2 (Golden Sweet)"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 1, "endWeek": 52, "regionName": "Veracruz (Isla y Juan Rodríguez Clara)"},
        {"country": "Brasil", "countryCode": "BR", "hemisphere": 1, "startWeek": 1, "endWeek": 52, "regionName": "Pará y Bahía"}
    ],

    # 17. HIGO
    ("Higo", "Cuello de Dama (Black Mission)"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 20, "endWeek": 34, "regionName": "Morelos y Puebla"},
        {"country": "Perú", "countryCode": "PE", "hemisphere": 1, "startWeek": 1, "endWeek": 12, "regionName": "Arequipa e Ica"},
        {"country": "Turquía", "countryCode": "TR", "hemisphere": 2, "startWeek": 34, "endWeek": 42, "regionName": "Bursa"}
    ],
    ("Higo", "Brown Turkey"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 22, "endWeek": 38, "regionName": "Baja California Sur (Vizcaíno) y Puebla"}
    ],

    # 18. OLIVO / ACEITUNA
    ("Olivo / Aceituna", "Arbequina"): [
        {"country": "Perú", "countryCode": "PE", "hemisphere": 1, "startWeek": 16, "endWeek": 24, "regionName": "Tacna (La Yarada) y Arequipa"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 40, "endWeek": 48, "regionName": "Toscana y Umbría"}
    ],
    ("Olivo / Aceituna", "Picual"): [
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 18, "endWeek": 26, "regionName": "Mendoza y San Juan"},
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 42, "endWeek": 50, "regionName": "Puglia y Calabria"}
    ],

    # 19. ALMENDRA
    ("Almendra", "Guara"): [
        {"country": "Portugal", "countryCode": "PT", "hemisphere": 2, "startWeek": 33, "endWeek": 38, "regionName": "Alentejo"}
    ],

    # 20. POMELO / TORONJA
    ("Pomelo / Toronja", "Star Ruby"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 40, "endWeek": 14, "regionName": "Tamaulipas (Victoria) y Veracruz"}
    ],
    ("Pomelo / Toronja", "Rio Red"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 38, "endWeek": 16, "regionName": "Tamaulipas y Nuevo León"}
    ],

    # 21. KIWI
    ("Kiwi", "Hayward"): [
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 42, "endWeek": 48, "regionName": "Lazio (Latina) y Véneto (Verona)"},
        {"country": "Francia", "countryCode": "FR", "hemisphere": 2, "startWeek": 43, "endWeek": 49, "regionName": "Landas y Valle del Garona"}
    ],
    ("Kiwi", "SunGold (Zespri G3)"): [
        {"country": "Italia", "countryCode": "IT", "hemisphere": 2, "startWeek": 39, "endWeek": 44, "regionName": "Lazio y Calabria"}
    ],
    ("Kiwi", "Dori"): [
        {"country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 38, "endWeek": 42, "regionName": "Galicia"}
    ],

    # 22. FRAMBUESA
    ("Frambuesa", "Heritage"): [
        {"country": "Polonia", "countryCode": "PL", "hemisphere": 2, "startWeek": 30, "endWeek": 42, "regionName": "Lublin"}
    ],
    ("Frambuesa", "Adelita"): [
        {"country": "Marruecos", "countryCode": "MA", "hemisphere": 2, "startWeek": 42, "endWeek": 16, "regionName": "Souss-Massa"}
    ],

    # 23. GRANADA
    ("Granada", "Wonderful"): [
        {"country": "Turquía", "countryCode": "TR", "hemisphere": 2, "startWeek": 38, "endWeek": 46, "regionName": "Antalya y Mersin"},
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 32, "endWeek": 40, "regionName": "Hidalgo (Valle del Mezquital) y Sonora"}
    ],
    ("Granada", "Acco"): [
        {"country": "Turquía", "countryCode": "TR", "hemisphere": 2, "startWeek": 34, "endWeek": 40, "regionName": "Adana"}
    ],

    # 24. NUEZ DE NOGAL
    ("Nuez de Nogal", "Chandler"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 38, "endWeek": 46, "regionName": "Chihuahua (Casas Grandes) y Coahuila"},
        {"country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 12, "endWeek": 18, "regionName": "Catamarca, La Rioja y Mendoza"},
        {"country": "Francia", "countryCode": "FR", "hemisphere": 2, "startWeek": 38, "endWeek": 44, "regionName": "Grenoble y Dordoña (Périgord)"}
    ],
    ("Nuez de Nogal", "Serr"): [
        {"country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 36, "endWeek": 44, "regionName": "Sonora y Durango"}
    ],
}

print(f"Total variety targets for enrichment: {len(ADDITIONAL_HARVEST_WINDOWS)}")
total_windows_to_add = sum(len(windows) for windows in ADDITIONAL_HARVEST_WINDOWS.values())
print(f"Total harvest windows to add: {total_windows_to_add}")

