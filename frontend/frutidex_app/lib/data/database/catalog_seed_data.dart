// Copia inicial del catálogo para consultar sin conexión.
const String globalCatalogJsonRaw = r'''{
  "catalogVersion": "3.2.0",
  "totalSpecies": 24,
  "dataSources": [
    {
      "name": "FAO Crop Calendar API",
      "provider": "Food and Agriculture Organization of the United Nations (FAO)",
      "url": "https://cropcalendar.apps.fao.org/api/v1",
      "scope": "Global baseline planting and harvesting windows for 260+ crops across 58 official countries"
    },
    {
      "name": "International Agronomic Research Institutes",
      "providers": "INIA (Chile), IRTA & MAPA (España), MIDAGRI (Perú), USDA-ARS (EE.UU.), INTA (Argentina)",
      "scope": "Commercial variety phenology, °Brix, equatorial caliber, acidity, and regional harvest calendars"
    }
  ],
  "species": [
    {
      "id": 1,
      "scientificName": "Prunus avium",
      "iconName": "cherry",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032742_7e56835f_atlas-cherry.webp",
      "faoCropId": "0085",
      "translations": {
        "es": {
          "commonName": "Cereza",
          "description": "Fruto carnoso de carozo, de color rojo oscuro a caoba, alta demanda de exportación."
        },
        "en": {
          "commonName": "Sweet Cherry",
          "description": "Fleshy stone fruit, deep red to dark mahogany, premium export crop."
        }
      },
      "varieties": [
        {
          "name": "Brooks",
          "breederOrigin": "EE.UU. (UC Davis)",
          "brixMin": 17.0,
          "brixMax": 20.5,
          "acidityLevel": 7.5,
          "caliberStandard": "28-30mm",
          "hexColorSample": "#520417",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261224181802_0378b414_frutidex-cherry-brooks.jpg",
          "translations": {
            "es": {
              "description": "Cereza extra temprana de notable firmeza y pulpa crujiente. Esencial para abrir los primeros embarques aéreos a Asia en noviembre.",
              "skinColorDescription": "Rojo caoba brillante"
            },
            "en": {
              "description": "Ultra-early firm cherry with crunchy sweet flesh, coveted for early November air-freight export to Asian markets.",
              "skinColorDescription": "Glossy bright mahogany red"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 44,
              "endWeek": 47,
              "regionName": "Ovalle (Limarí) y San Felipe"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 19,
              "endWeek": 22,
              "regionName": "San Joaquin Valley (California)"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 18,
              "endWeek": 21,
              "regionName": "Murcia y Valle del Ebro"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 46,
              "endWeek": 49,
              "regionName": "Mendoza (Valle de Uco)"
            }
          ]
        },
        {
          "name": "Santina",
          "breederOrigin": "Canadá (Summerland)",
          "brixMin": 17.0,
          "brixMax": 21.0,
          "acidityLevel": 7.2,
          "caliberStandard": "28-30mm",
          "hexColorSample": "#5C061C",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261224181802_5a5add22_frutidex-cherry-santina.jpg",
          "translations": {
            "es": {
              "description": "Variedad temprana muy codiciada para envíos aéreos. Pulpa firme y sabor suave.",
              "skinColorDescription": "Rojo caoba brillante"
            },
            "en": {
              "description": "Early variety coveted for opening air-freight markets. Firm flesh and mild flavor.",
              "skinColorDescription": "Bright mahogany red"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 45,
              "endWeek": 49,
              "regionName": "Valle Central (O'Higgins y Maule)"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 20,
              "endWeek": 22,
              "regionName": "Valle del Jerte (Extremadura)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 46,
              "endWeek": 50,
              "regionName": "Mendoza y Valle de Uco"
            },
            {
              "country": "Turquía",
              "countryCode": "TR",
              "hemisphere": 2,
              "startWeek": 22,
              "endWeek": 25,
              "regionName": "Esmirna y Manisa"
            }
          ]
        },
        {
          "name": "Lapins",
          "breederOrigin": "Canadá (Summerland)",
          "brixMin": 18.0,
          "brixMax": 22.0,
          "acidityLevel": 8.0,
          "caliberStandard": "28-32mm",
          "hexColorSample": "#4A0413",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261224181802_c641afce_frutidex-cherry-lapins.jpg",
          "translations": {
            "es": {
              "description": "Variedad autofértil de enorme productividad. Fruto grande, firme y resistente a la lluvia.",
              "skinColorDescription": "Rojo oscuro purpúreo"
            },
            "en": {
              "description": "Self-fertile variety with high yields. Large, firm fruit with high rain crack resistance.",
              "skinColorDescription": "Dark purple red"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 50,
              "endWeek": 52,
              "regionName": "Valle de Curicó y Maule"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 23,
              "endWeek": 25,
              "regionName": "Zaragoza y Valle del Ebro"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 25,
              "endWeek": 28,
              "regionName": "Yakima Valley (Washington)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 51,
              "endWeek": 1,
              "regionName": "Valle de Uco y Neuquén"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 22,
              "endWeek": 26,
              "regionName": "Puglia (Turi) y Módena (Vignola)"
            },
            {
              "country": "Australia",
              "countryCode": "AU",
              "hemisphere": 1,
              "startWeek": 51,
              "endWeek": 4,
              "regionName": "Tasmania (Huon Valley)"
            },
            {
              "country": "Nueva Zelanda",
              "countryCode": "NZ",
              "hemisphere": 1,
              "startWeek": 51,
              "endWeek": 4,
              "regionName": "Central Otago (Cromwell)"
            }
          ]
        },
        {
          "name": "Regina",
          "breederOrigin": "Alemania (Jork)",
          "brixMin": 19.0,
          "brixMax": 23.0,
          "acidityLevel": 8.5,
          "caliberStandard": "28-32mm",
          "hexColorSample": "#3F0310",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261224181802_27c3a8f6_frutidex-cherry-regina.jpg",
          "translations": {
            "es": {
              "description": "Variedad tardía de excelente calidad poscosecha para largos viajes marítimos. Pedúnculo firme.",
              "skinColorDescription": "Rojo caoba muy oscuro"
            },
            "en": {
              "description": "Late-season variety outstanding for ocean shipping. Long, firm stem.",
              "skinColorDescription": "Very dark mahogany"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 52,
              "endWeek": 2,
              "regionName": "Región de Los Lagos (Osorno)"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 25,
              "endWeek": 28,
              "regionName": "Lleida y El Bierzo"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 27,
              "endWeek": 30,
              "regionName": "Hood River (Oregon) y Wenatchee (WA)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 52,
              "endWeek": 4,
              "regionName": "Los Antiguos (Santa Cruz) y Valle de Uco"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 24,
              "endWeek": 28,
              "regionName": "Trentino-Alto Adige"
            }
          ]
        },
        {
          "name": "Bing",
          "breederOrigin": "EE.UU. (Oregon)",
          "brixMin": 18.0,
          "brixMax": 22.0,
          "acidityLevel": 7.8,
          "caliberStandard": "26-30mm",
          "hexColorSample": "#460010",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261224181802_636d37d7_frutidex-cherry-bing.jpg",
          "translations": {
            "es": {
              "description": "El clásico histórico de exportación. Pulpa firme, crocante y muy dulce.",
              "skinColorDescription": "Granate oscuro a negro"
            },
            "en": {
              "description": "The historic benchmark for sweet cherries. Extremely firm, crunchy, and sweet.",
              "skinColorDescription": "Dark garnet to near black"
            }
          },
          "harvestWindows": [
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 23,
              "endWeek": 26,
              "regionName": "San Joaquin Valley CA y Yakima WA"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 49,
              "endWeek": 51,
              "regionName": "Rancagua y O'Higgins"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 49,
              "endWeek": 52,
              "regionName": "Mendoza y Alto Valle"
            }
          ]
        }
      ]
    },
    {
      "id": 2,
      "scientificName": "Malus domestica",
      "iconName": "apple",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032742_029df543_atlas-apple.webp",
      "faoCropId": "0012",
      "translations": {
        "es": {
          "commonName": "Manzana",
          "description": "Fruta pomácea de gran versatilidad agronómica y prolongada guarda frigorífica."
        },
        "en": {
          "commonName": "Apple",
          "description": "Pome fruit known for versatile cultivation and extended cold storage capability."
        }
      },
      "varieties": [
        {
          "name": "Royal Gala",
          "breederOrigin": "Nueva Zelanda",
          "brixMin": 12.0,
          "brixMax": 15.0,
          "acidityLevel": 4.5,
          "caliberStandard": "75-80mm",
          "hexColorSample": "#DE3831",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_5679e048_frutidex-apple-royal-gala.jpg",
          "translations": {
            "es": {
              "description": "Manzana bicolor dulce y aromática. Pulpa densa, jugosa y crujiente al morder.",
              "skinColorDescription": "Estrías rojas sobre fondo amarillo"
            },
            "en": {
              "description": "Sweet and aromatic bi-colored apple. Dense, highly juicy and crisp texture.",
              "skinColorDescription": "Red stripes over yellow background"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 6,
              "endWeek": 9,
              "regionName": "Valle del Maule"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 32,
              "endWeek": 35,
              "regionName": "Girona (Cataluña)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 4,
              "endWeek": 8,
              "regionName": "Alto Valle de Río Negro"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 33,
              "endWeek": 37,
              "regionName": "Wenatchee y Yakima (WA)"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 32,
              "endWeek": 38,
              "regionName": "Cuauhtémoc y Bachíniva (Chihuahua)"
            },
            {
              "country": "Brasil",
              "countryCode": "BR",
              "hemisphere": 1,
              "startWeek": 4,
              "endWeek": 9,
              "regionName": "São Joaquim (SC) y Vacaria (RS)"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 33,
              "endWeek": 37,
              "regionName": "Trentino-Alto Adige (Tirol del Sur)"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 4,
              "endWeek": 8,
              "regionName": "Western Cape (Ceres y Elgin)"
            },
            {
              "country": "Francia",
              "countryCode": "FR",
              "hemisphere": 2,
              "startWeek": 33,
              "endWeek": 37,
              "regionName": "Valle del Loira y Provenza"
            },
            {
              "country": "Australia",
              "countryCode": "AU",
              "hemisphere": 1,
              "startWeek": 6,
              "endWeek": 10,
              "regionName": "Victoria (Goulburn Valley)"
            },
            {
              "country": "Nueva Zelanda",
              "countryCode": "NZ",
              "hemisphere": 1,
              "startWeek": 7,
              "endWeek": 12,
              "regionName": "Hawke's Bay"
            }
          ]
        },
        {
          "name": "Cripps Pink (Pink Lady)",
          "breederOrigin": "Australia",
          "brixMin": 13.5,
          "brixMax": 16.0,
          "acidityLevel": 6.0,
          "caliberStandard": "70-80mm",
          "hexColorSample": "#E86D82",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_60f68cc9_frutidex-apple-cripps-pink-pink-lady.jpg",
          "translations": {
            "es": {
              "description": "Distinguida por su rubor rosado sobre piel verde-amarilla. Gran balance azúcar-acidez.",
              "skinColorDescription": "Rosa intenso ruborizado"
            },
            "en": {
              "description": "Known for its distinct pink blush over green-yellow skin. Great sugar-acid balance.",
              "skinColorDescription": "Deep pink blush"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 15,
              "endWeek": 18,
              "regionName": "Región de O'Higgins y Maule"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 43,
              "endWeek": 46,
              "regionName": "Lleida (Cataluña)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 14,
              "endWeek": 17,
              "regionName": "Río Negro y Neuquén"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 42,
              "endWeek": 46,
              "regionName": "Columbia Basin (Washington)"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 38,
              "endWeek": 44,
              "regionName": "Chihuahua (Cuauhtémoc y Namiquipa)"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 42,
              "endWeek": 46,
              "regionName": "Alto Adige y Trentino"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 15,
              "endWeek": 19,
              "regionName": "Ceres (Western Cape)"
            },
            {
              "country": "Francia",
              "countryCode": "FR",
              "hemisphere": 2,
              "startWeek": 43,
              "endWeek": 47,
              "regionName": "Sureste y Valle del Ródano"
            }
          ]
        },
        {
          "name": "Fuji",
          "breederOrigin": "Japón (Aomori)",
          "brixMin": 14.0,
          "brixMax": 17.5,
          "acidityLevel": 4.0,
          "caliberStandard": "75-85mm",
          "hexColorSample": "#C7383F",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_a4ae3e50_frutidex-apple-fuji.jpg",
          "translations": {
            "es": {
              "description": "Manzana dulce de altísimo contenido de azúcar y crocancia insuperable. Larga vida de anaquel.",
              "skinColorDescription": "Rojo estriado suave sobre amarillo"
            },
            "en": {
              "description": "Very sweet apple with high sugar content and outstanding crunch. Long shelf life.",
              "skinColorDescription": "Soft red striping over yellow"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 12,
              "endWeek": 15,
              "regionName": "Maule y Curicó"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 39,
              "endWeek": 42,
              "regionName": "Aragón y Girona"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 40,
              "endWeek": 44,
              "regionName": "Yakima y Wenatchee (WA)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 10,
              "endWeek": 14,
              "regionName": "Alto Valle de Río Negro"
            },
            {
              "country": "Brasil",
              "countryCode": "BR",
              "hemisphere": 1,
              "startWeek": 12,
              "endWeek": 16,
              "regionName": "São Joaquim (Santa Catarina)"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 39,
              "endWeek": 43,
              "regionName": "Alto Adige y Véneto"
            },
            {
              "country": "Nueva Zelanda",
              "countryCode": "NZ",
              "hemisphere": 1,
              "startWeek": 12,
              "endWeek": 16,
              "regionName": "Nelson y Hawke's Bay"
            }
          ]
        },
        {
          "name": "Granny Smith",
          "breederOrigin": "Australia",
          "brixMin": 11.0,
          "brixMax": 13.5,
          "acidityLevel": 9.5,
          "caliberStandard": "70-80mm",
          "hexColorSample": "#7BB643",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_f80e42c7_frutidex-apple-granny-smith.jpg",
          "translations": {
            "es": {
              "description": "La reina de las manzanas ácidas y verdes. Pulpa muy dura, jugosa y fresca.",
              "skinColorDescription": "Verde esmeralda brillante con lenticelas"
            },
            "en": {
              "description": "The quintessential tart green apple. Very crisp, hard texture and high acidity.",
              "skinColorDescription": "Bright emerald green with white lenticels"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 10,
              "endWeek": 14,
              "regionName": "O'Higgins y Maule"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 9,
              "endWeek": 13,
              "regionName": "Alto Valle de Río Negro"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 36,
              "endWeek": 40,
              "regionName": "Lleida (Cataluña)"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 37,
              "endWeek": 41,
              "regionName": "Washington State"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 10,
              "endWeek": 14,
              "regionName": "Elgin (Western Cape)"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 38,
              "endWeek": 42,
              "regionName": "Trentino"
            },
            {
              "country": "Australia",
              "countryCode": "AU",
              "hemisphere": 1,
              "startWeek": 10,
              "endWeek": 14,
              "regionName": "New South Wales (Orange y Batlow)"
            }
          ]
        }
      ]
    },
    {
      "id": 3,
      "scientificName": "Vitis vinifera",
      "iconName": "grape",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032742_5eb54b3c_atlas-grape.webp",
      "faoCropId": "0151",
      "translations": {
        "es": {
          "commonName": "Uva de Mesa",
          "description": "Baya en racimos carnosos, altamente seleccionada por crocancia y apirenia."
        },
        "en": {
          "commonName": "Table Grape",
          "description": "Clustered berries bred specifically for crunchiness and seedlessness."
        }
      },
      "varieties": [
        {
          "name": "Flame Seedless",
          "breederOrigin": "EE.UU. (USDA Fresno)",
          "brixMin": 16.0,
          "brixMax": 19.0,
          "acidityLevel": 5.0,
          "caliberStandard": "18-22mm",
          "hexColorSample": "#B71C1C",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_3765f27a_frutidex-grape-flame-seedless.jpg",
          "translations": {
            "es": {
              "description": "La uva roja sin semilla que inaugura la temporada de exportación. Bayas redondas crujientes con sabor dulce refrescante.",
              "skinColorDescription": "Rojo carmesí brillante uniforme"
            },
            "en": {
              "description": "Early crisp red seedless grape kicking off the export shipping window. Round berries with refreshing sweetness.",
              "skinColorDescription": "Uniform bright crimson red"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 45,
              "endWeek": 50,
              "regionName": "Valle de Copiapó y Valle del Huasco"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 21,
              "endWeek": 27,
              "regionName": "Coachella Valley (California)"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 28,
              "endWeek": 33,
              "regionName": "Murcia y Alicante"
            },
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 41,
              "endWeek": 47,
              "regionName": "Piura"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 19,
              "endWeek": 25,
              "regionName": "Hermosillo, Pesqueira y Caborca (Sonora)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 48,
              "endWeek": 4,
              "regionName": "San Juan (Valle de Tulum)"
            },
            {
              "country": "Brasil",
              "countryCode": "BR",
              "hemisphere": 1,
              "startWeek": 36,
              "endWeek": 48,
              "regionName": "Valle del São Francisco (Petrolina)"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 48,
              "endWeek": 4,
              "regionName": "Orange River y Hex River Valley"
            },
            {
              "country": "Australia",
              "countryCode": "AU",
              "hemisphere": 1,
              "startWeek": 2,
              "endWeek": 8,
              "regionName": "Sunraysia (Victoria y Riverland)"
            }
          ]
        },
        {
          "name": "Crimson Seedless",
          "breederOrigin": "EE.UU. (USDA Fresno)",
          "brixMin": 18.0,
          "brixMax": 21.0,
          "acidityLevel": 5.0,
          "caliberStandard": "18-22mm",
          "hexColorSample": "#A32842",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_8cbe2e6c_frutidex-grape-crimson-seedless.jpg",
          "translations": {
            "es": {
              "description": "Uva roja sin semilla tardía. Bayas cilíndricas crujientes y pedicelo firme.",
              "skinColorDescription": "Rojo carmesí brillante"
            },
            "en": {
              "description": "Late season seedless red grape. Elongated berries with crunchy flesh.",
              "skinColorDescription": "Bright crimson red"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 8,
              "endWeek": 13,
              "regionName": "Valle de Aconcagua"
            },
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 44,
              "endWeek": 50,
              "regionName": "Valle de Ica"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 35,
              "endWeek": 41,
              "regionName": "Región de Murcia"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 34,
              "endWeek": 42,
              "regionName": "San Joaquin Valley (CA)"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 4,
              "endWeek": 12,
              "regionName": "Hex River Valley (Western Cape)"
            }
          ]
        },
        {
          "name": "Sweet Globe",
          "breederOrigin": "EE.UU. (IFG)",
          "brixMin": 18.0,
          "brixMax": 22.0,
          "acidityLevel": 4.5,
          "caliberStandard": "22-26mm",
          "hexColorSample": "#8EB021",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_c1d5d6ed_frutidex-grape-sweet-globe.jpg",
          "translations": {
            "es": {
              "description": "Uva blanca sin semilla de calibre jumbo. Textura extremadamente crocante.",
              "skinColorDescription": "Verde claro brillante"
            },
            "en": {
              "description": "Jumbo seedless green grape. Exceptionally crunchy texture and refreshing flavor.",
              "skinColorDescription": "Bright light green"
            }
          },
          "harvestWindows": [
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 40,
              "endWeek": 48,
              "regionName": "Piura e Ica"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 5,
              "endWeek": 10,
              "regionName": "Copiapó y San Felipe"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 32,
              "endWeek": 38,
              "regionName": "Alicante y Murcia"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 2,
              "endWeek": 8,
              "regionName": "Western Cape"
            }
          ]
        },
        {
          "name": "Thompson Seedless",
          "breederOrigin": "EE.UU. / Sultana",
          "brixMin": 16.5,
          "brixMax": 20.0,
          "acidityLevel": 5.5,
          "caliberStandard": "16-19mm",
          "hexColorSample": "#A2B75A",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_f9cf5bfe_frutidex-grape-thompson-seedless.jpg",
          "translations": {
            "es": {
              "description": "El clásico cultivar blanco sin semilla. Baya ovalada, jugosa y de suave dulzor.",
              "skinColorDescription": "Verde ámbar transparente"
            },
            "en": {
              "description": "The benchmark seedless green grape. Oval berries with sweet, tender flesh.",
              "skinColorDescription": "Pale green to amber"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 3,
              "endWeek": 8,
              "regionName": "Copiapó y Aconcagua"
            },
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 38,
              "endWeek": 44,
              "regionName": "Piura"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 28,
              "endWeek": 34,
              "regionName": "Coachella y San Joaquin (CA)"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 20,
              "endWeek": 26,
              "regionName": "Caborca y Hermosillo (Sonora)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 2,
              "endWeek": 7,
              "regionName": "San Juan"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 46,
              "endWeek": 52,
              "regionName": "Orange River"
            }
          ]
        },
        {
          "name": "Red Globe",
          "breederOrigin": "EE.UU. (UC Davis)",
          "brixMin": 16.0,
          "brixMax": 19.5,
          "acidityLevel": 4.8,
          "caliberStandard": "24-30mm",
          "hexColorSample": "#9E2A4B",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_054a251a_frutidex-grape-red-globe.jpg",
          "translations": {
            "es": {
              "description": "Uva rosada de enorme calibre con semilla. Gran firmeza y resistencia a viajes largos a Asia.",
              "skinColorDescription": "Rojo rubí brillante"
            },
            "en": {
              "description": "Large-berried seeded red grape. Superb firmness and long ocean transit survival.",
              "skinColorDescription": "Ruby red"
            }
          },
          "harvestWindows": [
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 42,
              "endWeek": 51,
              "regionName": "Ica y Piura"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 6,
              "endWeek": 12,
              "regionName": "Valle Central"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 36,
              "endWeek": 42,
              "regionName": "Murcia"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 5,
              "endWeek": 11,
              "regionName": "San Juan y Mendoza"
            },
            {
              "country": "Brasil",
              "countryCode": "BR",
              "hemisphere": 1,
              "startWeek": 34,
              "endWeek": 46,
              "regionName": "Petrolina (Pernambuco)"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 34,
              "endWeek": 44,
              "regionName": "Puglia y Sicilia"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 22,
              "endWeek": 28,
              "regionName": "Hermosillo (Sonora)"
            }
          ]
        }
      ]
    },
    {
      "id": 4,
      "scientificName": "Vaccinium corymbosum",
      "iconName": "blueberry",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032742_1b08d1f2_atlas-blueberry.webp",
      "faoCropId": "0095",
      "translations": {
        "es": {
          "commonName": "Arándano",
          "description": "Baya azul oscura de alto contenido antioxidante, demanda global constante."
        },
        "en": {
          "commonName": "Blueberry",
          "description": "Dark blue antioxidant-rich superfruit with sustained global market demand."
        }
      },
      "varieties": [
        {
          "name": "Duke",
          "breederOrigin": "EE.UU. (USDA)",
          "brixMin": 12.0,
          "brixMax": 14.5,
          "acidityLevel": 6.5,
          "caliberStandard": "16-20mm",
          "hexColorSample": "#2B3A67",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_107f3774_frutidex-blueberry-ventura.jpg",
          "translations": {
            "es": {
              "description": "Variedad estándar temprana. Frutos de calibre uniforme, pruina clara y cicatriz seca.",
              "skinColorDescription": "Azul claro con pruina"
            },
            "en": {
              "description": "Standard early highbush blueberry. Uniform berry size with light blue bloom.",
              "skinColorDescription": "Light blue with heavy wax bloom"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 45,
              "endWeek": 49,
              "regionName": "Centro-Sur (Ñuble y Biobío)"
            },
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 32,
              "endWeek": 40,
              "regionName": "La Libertad (Trujillo y Chao)"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 18,
              "endWeek": 23,
              "regionName": "Huelva (Andalucía)"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 26,
              "endWeek": 30,
              "regionName": "Willamette Valley (Oregon)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 40,
              "endWeek": 45,
              "regionName": "Entre Ríos (Concordia)"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 38,
              "endWeek": 46,
              "regionName": "Western Cape"
            }
          ]
        },
        {
          "name": "Legacy",
          "breederOrigin": "EE.UU. (USDA)",
          "brixMin": 13.0,
          "brixMax": 16.0,
          "acidityLevel": 5.8,
          "caliberStandard": "16-19mm",
          "hexColorSample": "#1F2D52",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_107f3774_frutidex-blueberry-ventura.jpg",
          "translations": {
            "es": {
              "description": "Gran productividad y excepcional sabor dulce y aromático. Firmeza poscosecha superior.",
              "skinColorDescription": "Azul medio con pruina persistente"
            },
            "en": {
              "description": "High yielding with exceptional sweet and aromatic flavor. Superior post-harvest firmness.",
              "skinColorDescription": "Medium blue with persistent bloom"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 50,
              "endWeek": 2,
              "regionName": "Maule, Ñuble y Araucanía"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 38,
              "endWeek": 46,
              "regionName": "Entre Ríos y Tucumán"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 28,
              "endWeek": 32,
              "regionName": "Hammonton (NJ) y Michigan"
            }
          ]
        },
        {
          "name": "Biloxi",
          "breederOrigin": "EE.UU. (USDA)",
          "brixMin": 11.5,
          "brixMax": 14.0,
          "acidityLevel": 7.0,
          "caliberStandard": "14-17mm",
          "hexColorSample": "#1A2542",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_107f3774_frutidex-blueberry-ventura.jpg",
          "translations": {
            "es": {
              "description": "Variedad sin requerimiento de horas frío. Base del despegue agroexportador en climas subtropicales.",
              "skinColorDescription": "Azul oscuro con pruina media"
            },
            "en": {
              "description": "Zero-chill variety. The backbone of subtropical high-yield blueberry export.",
              "skinColorDescription": "Dark blue with moderate bloom"
            }
          },
          "harvestWindows": [
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 26,
              "endWeek": 44,
              "regionName": "La Libertad, Lambayeque e Ica"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 38,
              "endWeek": 48,
              "regionName": "Jalisco y Michoacán"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 12,
              "endWeek": 18,
              "regionName": "Huelva (Andalucía)"
            }
          ]
        },
        {
          "name": "Ventura",
          "breederOrigin": "EE.UU. (Fall Creek)",
          "brixMin": 12.5,
          "brixMax": 15.0,
          "acidityLevel": 6.2,
          "caliberStandard": "18-22mm",
          "hexColorSample": "#23335A",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_107f3774_frutidex-blueberry-ventura.jpg",
          "translations": {
            "es": {
              "description": "Variedad temprana de muy bajo frío con frutos grandes y excelente textura crujiente.",
              "skinColorDescription": "Azul claro brillante"
            },
            "en": {
              "description": "Low-chill early variety with jumbo berry size and crunchy bite.",
              "skinColorDescription": "Bright light blue"
            }
          },
          "harvestWindows": [
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 26,
              "endWeek": 46,
              "regionName": "Trujillo e Ica"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 14,
              "endWeek": 20,
              "regionName": "Andalucía"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 42,
              "endWeek": 48,
              "regionName": "Coquimbo y Valparaíso"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 40,
              "endWeek": 18,
              "regionName": "Jalisco, Michoacán y Sinaloa"
            }
          ]
        }
      ]
    },
    {
      "id": 5,
      "scientificName": "Persea americana",
      "iconName": "avocado",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032742_c2e2d47d_atlas-avocado.webp",
      "faoCropId": "0020",
      "translations": {
        "es": {
          "commonName": "Palta / Aguacate",
          "description": "Fruto oleaginoso subtropical con pulpa cremosa y grasas saludables."
        },
        "en": {
          "commonName": "Avocado",
          "description": "Subtropical oil-rich fruit with creamy texture and healthy monounsaturated fats."
        }
      },
      "varieties": [
        {
          "name": "Hass",
          "breederOrigin": "EE.UU. (California)",
          "brixMin": 22.0,
          "brixMax": 28.0,
          "acidityLevel": 1.2,
          "caliberStandard": "Calibre 12-24 (170-260g)",
          "hexColorSample": "#384E29",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_d2cc1c42_frutidex-avocado-hass.jpg",
          "translations": {
            "es": {
              "description": "La variedad reina del comercio mundial. Piel rugosa que vira a negro al madurar.",
              "skinColorDescription": "Verde oscuro rugoso a violáceo negro"
            },
            "en": {
              "description": "The dominant commercial avocado worldwide. Pebbly skin that turns purple-black.",
              "skinColorDescription": "Rough dark green turning to purplish black"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 32,
              "endWeek": 48,
              "regionName": "Valle de Petorca y Quillota"
            },
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 10,
              "endWeek": 36,
              "regionName": "La Libertad, Ica y Lima"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 36,
              "endWeek": 20,
              "regionName": "Michoacán y Jalisco"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 48,
              "endWeek": 16,
              "regionName": "La Axarquía (Málaga y Granada)"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 14,
              "endWeek": 36,
              "regionName": "San Diego y Ventura (CA)"
            },
            {
              "country": "Brasil",
              "countryCode": "BR",
              "hemisphere": 1,
              "startWeek": 16,
              "endWeek": 30,
              "regionName": "São Paulo y Minas Gerais"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 12,
              "endWeek": 32,
              "regionName": "Limpopo y Mpumalanga"
            },
            {
              "country": "Australia",
              "countryCode": "AU",
              "hemisphere": 1,
              "startWeek": 18,
              "endWeek": 36,
              "regionName": "Queensland y Western Australia"
            },
            {
              "country": "Nueva Zelanda",
              "countryCode": "NZ",
              "hemisphere": 1,
              "startWeek": 36,
              "endWeek": 12,
              "regionName": "Bay of Plenty y Northland"
            },
            {
              "country": "Ecuador",
              "countryCode": "EC",
              "hemisphere": 1,
              "startWeek": 32,
              "endWeek": 48,
              "regionName": "Pichincha e Imbabura"
            }
          ]
        },
        {
          "name": "Fuerte",
          "breederOrigin": "México / California",
          "brixMin": 18.0,
          "brixMax": 24.0,
          "acidityLevel": 1.5,
          "caliberStandard": "Calibre 14-22 (200-280g)",
          "hexColorSample": "#466932",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_93ce202e_frutidex-avocado-fuerte.jpg",
          "translations": {
            "es": {
              "description": "Variedad de piel verde lisa que no cambia de color al madurar. Pulpa muy mantecosa.",
              "skinColorDescription": "Verde mate flexible"
            },
            "en": {
              "description": "Smooth green-skinned variety that stays green when ripe. Creamy hazelnut flavor.",
              "skinColorDescription": "Smooth dull green"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 22,
              "endWeek": 34,
              "regionName": "Valparaíso y Metropolitana"
            },
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 12,
              "endWeek": 24,
              "regionName": "Valles interandinos y Costa"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 44,
              "endWeek": 8,
              "regionName": "Málaga y Granada"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 20,
              "endWeek": 36,
              "regionName": "Puebla (Atlixco) y Michoacán"
            },
            {
              "country": "Brasil",
              "countryCode": "BR",
              "hemisphere": 1,
              "startWeek": 12,
              "endWeek": 22,
              "regionName": "São Paulo"
            }
          ]
        },
        {
          "name": "Bacon",
          "breederOrigin": "EE.UU. (California)",
          "brixMin": 16.0,
          "brixMax": 20.0,
          "acidityLevel": 1.4,
          "caliberStandard": "Calibre 16-24 (180-250g)",
          "hexColorSample": "#517439",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261224181802_b3fb2848_frutidex-avocado-bacon.jpg",
          "translations": {
            "es": {
              "description": "Excelente resistencia a heladas. Piel verde brillante y fina. Polinizador clave de Hass.",
              "skinColorDescription": "Verde brillante suave"
            },
            "en": {
              "description": "Cold-hardy green avocado with delicate skin. Important pollinator for Hass groves.",
              "skinColorDescription": "Smooth thin green"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 26,
              "endWeek": 36,
              "regionName": "Valparaíso"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 42,
              "endWeek": 5,
              "regionName": "Málaga y Valencia"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 44,
              "endWeek": 6,
              "regionName": "Central Coast (CA)"
            }
          ]
        }
      ]
    },
    {
      "id": 6,
      "scientificName": "Prunus persica",
      "iconName": "peach",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_1c514d08_atlas-peach.webp",
      "faoCropId": "0261",
      "translations": {
        "es": {
          "commonName": "Durazno / Melocotón",
          "description": "Fruto de carozo aterciopelado, pulpa amarilla o blanca, dulce y aromática."
        },
        "en": {
          "commonName": "Peach",
          "description": "Velvety stone fruit with sweet, aromatic yellow or white flesh."
        }
      },
      "varieties": [
        {
          "name": "Rich Lady",
          "breederOrigin": "EE.UU. (Zaiger)",
          "brixMin": 12.0,
          "brixMax": 15.0,
          "acidityLevel": 6.0,
          "caliberStandard": "Calibre A/AA (70-75mm)",
          "hexColorSample": "#E57373",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_19347e28_frutidex-peach-rich-lady.jpg",
          "translations": {
            "es": {
              "description": "Durazno temprano de pulpa amarilla, firmeza sobresaliente y rubor rojo intenso.",
              "skinColorDescription": "Rojo intenso luminoso"
            },
            "en": {
              "description": "Early yellow-fleshed peach with superior firmness and bright red blush.",
              "skinColorDescription": "Bright solid red"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 45,
              "endWeek": 49,
              "regionName": "Valle de Aconcagua y O'Higgins"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 24,
              "endWeek": 27,
              "regionName": "Murcia y Valle del Ebro"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 24,
              "endWeek": 28,
              "regionName": "Fresno y Central Valley (CA)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 48,
              "endWeek": 3,
              "regionName": "Mendoza y San Juan"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 24,
              "endWeek": 32,
              "regionName": "Chihuahua y Zacatecas"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 24,
              "endWeek": 28,
              "regionName": "Emilia-Romaña y Campania"
            }
          ]
        },
        {
          "name": "Elegant Lady",
          "breederOrigin": "EE.UU. (California)",
          "brixMin": 13.0,
          "brixMax": 16.5,
          "acidityLevel": 5.2,
          "caliberStandard": "Calibre AA/AAA (75-82mm)",
          "hexColorSample": "#E05A67",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_44d3e87f_frutidex-peach-o-henry.jpg",
          "translations": {
            "es": {
              "description": "Considerado el estándar de calidad de media estación. Muy aromático y pulpa densa.",
              "skinColorDescription": "Rojo carmesí sobre fondo dorado"
            },
            "en": {
              "description": "Benchmark mid-season yellow peach. Exceptional aromatics and dense texture.",
              "skinColorDescription": "Crimson red over golden yellow"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 2,
              "endWeek": 6,
              "regionName": "O'Higgins y Maule"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 28,
              "endWeek": 32,
              "regionName": "Lleida y Aragón"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 28,
              "endWeek": 33,
              "regionName": "San Joaquin Valley (CA)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 2,
              "endWeek": 6,
              "regionName": "Mendoza"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 28,
              "endWeek": 32,
              "regionName": "Forlì-Cesena y Véneto"
            }
          ]
        },
        {
          "name": "O'Henry",
          "breederOrigin": "EE.UU. (California)",
          "brixMin": 14.0,
          "brixMax": 17.5,
          "acidityLevel": 5.8,
          "caliberStandard": "Calibre AAA (80-88mm)",
          "hexColorSample": "#C44152",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_44d3e87f_frutidex-peach-o-henry.jpg",
          "translations": {
            "es": {
              "description": "El durazno tardío por excelencia. Gran calibre, pulpa consistente y coloración roja profunda.",
              "skinColorDescription": "Rojo oscuro veteado"
            },
            "en": {
              "description": "Classic late-season yellow peach. Jumbo size, firm texture, and deep red blush.",
              "skinColorDescription": "Mottled deep red"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 6,
              "endWeek": 10,
              "regionName": "Valle Central"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 32,
              "endWeek": 36,
              "regionName": "Aragón"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 33,
              "endWeek": 37,
              "regionName": "California"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 6,
              "endWeek": 10,
              "regionName": "Mendoza"
            }
          ]
        }
      ]
    },
    {
      "id": 7,
      "scientificName": "Pyrus communis",
      "iconName": "pear",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_bcc93a83_atlas-pear.webp",
      "faoCropId": "0264",
      "translations": {
        "es": {
          "commonName": "Pera",
          "description": "Fruta pomácea piriforme de pulpa suave, jugosa y aromática."
        },
        "en": {
          "commonName": "Pear",
          "description": "Pyriform pome fruit with tender, juicy and sweetly aromatic texture."
        }
      },
      "varieties": [
        {
          "name": "Packham's Triumph",
          "breederOrigin": "Australia",
          "brixMin": 12.5,
          "brixMax": 15.5,
          "acidityLevel": 3.8,
          "caliberStandard": "70-80mm",
          "hexColorSample": "#7CB342",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_df0ee6d2_frutidex-pear-packham-s-triumph.jpg",
          "translations": {
            "es": {
              "description": "Pera verde irregular muy jugosa y perfumada. Excelente capacidad de guarda frigorífica.",
              "skinColorDescription": "Verde claro a amarillento"
            },
            "en": {
              "description": "Highly juicy green pear with outstanding cold storage capacity.",
              "skinColorDescription": "Light green turning yellow"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 5,
              "endWeek": 9,
              "regionName": "Región de O'Higgins y Maule"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 3,
              "endWeek": 7,
              "regionName": "Alto Valle de Río Negro"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 34,
              "endWeek": 38,
              "regionName": "Lleida y Aragón"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 3,
              "endWeek": 8,
              "regionName": "Western Cape (Ceres y Elgin)"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 33,
              "endWeek": 37,
              "regionName": "Emilia-Romaña"
            },
            {
              "country": "Francia",
              "countryCode": "FR",
              "hemisphere": 2,
              "startWeek": 34,
              "endWeek": 38,
              "regionName": "Valle del Loira"
            }
          ]
        },
        {
          "name": "Abate Fetel",
          "breederOrigin": "Francia",
          "brixMin": 13.0,
          "brixMax": 16.5,
          "acidityLevel": 3.5,
          "caliberStandard": "65-75mm (Alargada)",
          "hexColorSample": "#8FA74B",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_c6bad217_frutidex-pear-abate-fetel.jpg",
          "translations": {
            "es": {
              "description": "Pera alargada de cuello estilizado y fino russeting. Muy apreciada en el mercado europeo.",
              "skinColorDescription": "Amarillo verdoso con russeting dorado"
            },
            "en": {
              "description": "Long-necked aristocratic pear with delicate russeting. Prized across Europe.",
              "skinColorDescription": "Yellow-green with golden russet"
            }
          },
          "harvestWindows": [
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 35,
              "endWeek": 39,
              "regionName": "Emilia-Romaña"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 6,
              "endWeek": 10,
              "regionName": "O'Higgins"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 4,
              "endWeek": 8,
              "regionName": "Río Negro"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 4,
              "endWeek": 9,
              "regionName": "Ceres (Western Cape)"
            },
            {
              "country": "Francia",
              "countryCode": "FR",
              "hemisphere": 2,
              "startWeek": 35,
              "endWeek": 39,
              "regionName": "Valle del Ródano"
            }
          ]
        },
        {
          "name": "D'Anjou",
          "breederOrigin": "Francia / Bélgica",
          "brixMin": 13.0,
          "brixMax": 16.0,
          "acidityLevel": 4.0,
          "caliberStandard": "75-85mm",
          "hexColorSample": "#6E993B",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_4b875c6e_frutidex-pear-d-anjou.jpg",
          "translations": {
            "es": {
              "description": "Pera cónica corta, cuello apenas distinguible. Pulpa densa de sabor refrescante y suave toque cítrico.",
              "skinColorDescription": "Verde brillante que no amarillea"
            },
            "en": {
              "description": "Short-necked egg-shaped pear. Dense juicy flesh with refreshing citrusy note.",
              "skinColorDescription": "Bright green, remains green"
            }
          },
          "harvestWindows": [
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 36,
              "endWeek": 41,
              "regionName": "Wenatchee y Hood River (WA/OR)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 5,
              "endWeek": 9,
              "regionName": "Alto Valle de Río Negro"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 7,
              "endWeek": 11,
              "regionName": "Maule"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 5,
              "endWeek": 10,
              "regionName": "Ceres (Western Cape)"
            }
          ]
        }
      ]
    },
    {
      "id": 8,
      "scientificName": "Prunus domestica",
      "iconName": "plum",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_88307e24_atlas-plum.webp",
      "faoCropId": "0278",
      "translations": {
        "es": {
          "commonName": "Ciruela",
          "description": "Fruto de carozo esférico o elíptico, pulpa carnosa dulce con matiz ácido."
        },
        "en": {
          "commonName": "Plum",
          "description": "Stone fruit with sweet flesh, rich skin tones, and versatile shelf-life."
        }
      },
      "varieties": [
        {
          "name": "Angeleno",
          "breederOrigin": "EE.UU. (California)",
          "brixMin": 16.0,
          "brixMax": 20.0,
          "acidityLevel": 6.5,
          "caliberStandard": "50-55mm",
          "hexColorSample": "#4A154B",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_b27a8265_frutidex-plum-black-amber.jpg",
          "translations": {
            "es": {
              "description": "Ciruela japonesa tardía de piel oscura y pulpa amarilla. La principal ciruela de exportación marítima.",
              "skinColorDescription": "Rojo violáceo casi negro"
            },
            "en": {
              "description": "Late Japanese plum with dark skin and yellow flesh. Premier ocean shipping plum.",
              "skinColorDescription": "Dark purple-black"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 6,
              "endWeek": 11,
              "regionName": "Valle Central (O'Higgins y Maule)"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 35,
              "endWeek": 40,
              "regionName": "Extremadura (Vegas Altas)"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 34,
              "endWeek": 39,
              "regionName": "San Joaquin Valley (CA)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 6,
              "endWeek": 11,
              "regionName": "Mendoza"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 34,
              "endWeek": 40,
              "regionName": "Emilia-Romaña"
            }
          ]
        },
        {
          "name": "Black Amber",
          "breederOrigin": "EE.UU. (California)",
          "brixMin": 14.5,
          "brixMax": 18.0,
          "acidityLevel": 7.0,
          "caliberStandard": "50-60mm",
          "hexColorSample": "#360C38",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_b27a8265_frutidex-plum-black-amber.jpg",
          "translations": {
            "es": {
              "description": "Ciruela negra temprana de fruto redondo y pulpa ámbar firme. Gran precocidad comercial.",
              "skinColorDescription": "Negro azulado brillante"
            },
            "en": {
              "description": "Early round black plum with firm amber flesh. Excellent early market window.",
              "skinColorDescription": "Glossy blue-black"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 50,
              "endWeek": 2,
              "regionName": "Valle Central"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 26,
              "endWeek": 29,
              "regionName": "Extremadura y Sevilla"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 26,
              "endWeek": 30,
              "regionName": "California"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 49,
              "endWeek": 3,
              "regionName": "Mendoza y Río Negro"
            }
          ]
        },
        {
          "name": "D'Agen",
          "breederOrigin": "Francia",
          "brixMin": 22.0,
          "brixMax": 28.0,
          "acidityLevel": 4.0,
          "caliberStandard": "30-38mm",
          "hexColorSample": "#532159",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_96df0804_frutidex-plum-d-agen.jpg",
          "translations": {
            "es": {
              "description": "La famosa ciruela de desecado o ciruela pasa. Muy alto contenido de azúcares naturales.",
              "skinColorDescription": "Púrpura rojizo con pruina azul"
            },
            "en": {
              "description": "The world benchmark prune plum for drying and fresh sweetness.",
              "skinColorDescription": "Reddish-purple with blue bloom"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 6,
              "endWeek": 10,
              "regionName": "O'Higgins y Maule"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 5,
              "endWeek": 9,
              "regionName": "Mendoza (San Rafael)"
            },
            {
              "country": "Francia",
              "countryCode": "FR",
              "hemisphere": 2,
              "startWeek": 34,
              "endWeek": 38,
              "regionName": "Lot-et-Garonne (Agen)"
            }
          ]
        }
      ]
    },
    {
      "id": 9,
      "scientificName": "Prunus armeniaca",
      "iconName": "apricot",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_14575820_atlas-apricot.webp",
      "faoCropId": "0013",
      "translations": {
        "es": {
          "commonName": "Damasco / Albaricoque",
          "description": "Fruto de carozo aterciopelado anaranjado, aroma intenso y sabor equilibrado."
        },
        "en": {
          "commonName": "Apricot",
          "description": "Golden-orange stone fruit with velvety skin and rich sweet-tart aroma."
        }
      },
      "varieties": [
        {
          "name": "Castlebrite",
          "breederOrigin": "EE.UU. (California)",
          "brixMin": 12.0,
          "brixMax": 15.0,
          "acidityLevel": 7.0,
          "caliberStandard": "45-50mm",
          "hexColorSample": "#FB8C00",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_b69ba1a2_frutidex-apricot-colorado.jpg",
          "translations": {
            "es": {
              "description": "Variedad precoz con atractivo rubor rojo. Pulpa firme y buena resistencia al transporte.",
              "skinColorDescription": "Naranja brillante con rubor rojo"
            },
            "en": {
              "description": "Early season apricot with bright orange-red blush and firm shipping texture.",
              "skinColorDescription": "Bright orange with red blush"
            }
          },
          "harvestWindows": [
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 19,
              "endWeek": 23,
              "regionName": "Murcia y Valencia"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 46,
              "endWeek": 49,
              "regionName": "Valle de Curicó"
            },
            {
              "country": "Turquía",
              "countryCode": "TR",
              "hemisphere": 2,
              "startWeek": 24,
              "endWeek": 28,
              "regionName": "Malatya"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 20,
              "endWeek": 24,
              "regionName": "Patterson y Fresno (California)"
            }
          ]
        },
        {
          "name": "Colorado",
          "breederOrigin": "España (CEBAS-CSIC)",
          "brixMin": 13.5,
          "brixMax": 17.0,
          "acidityLevel": 5.5,
          "caliberStandard": "48-55mm",
          "hexColorSample": "#E65100",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_b69ba1a2_frutidex-apricot-colorado.jpg",
          "translations": {
            "es": {
              "description": "Damasco autofértil de floración semitardía. Fruto de gran calibre y chapa roja muy viva.",
              "skinColorDescription": "Naranja intenso con chapa roja viva"
            },
            "en": {
              "description": "Self-fertile apricot with striking red blush and exceptional sweet flavor.",
              "skinColorDescription": "Deep orange with vivid red blush"
            }
          },
          "harvestWindows": [
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 21,
              "endWeek": 25,
              "regionName": "Murcia y Albacete"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 48,
              "endWeek": 51,
              "regionName": "O'Higgins"
            },
            {
              "country": "Francia",
              "countryCode": "FR",
              "hemisphere": 2,
              "startWeek": 24,
              "endWeek": 28,
              "regionName": "Valle del Ródano y Rosellón"
            },
            {
              "country": "Turquía",
              "countryCode": "TR",
              "hemisphere": 2,
              "startWeek": 26,
              "endWeek": 30,
              "regionName": "Malatya"
            }
          ]
        }
      ]
    },
    {
      "id": 10,
      "scientificName": "Citrus sinensis",
      "iconName": "orange",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_88caa3e4_atlas-orange.webp",
      "faoCropId": "0249",
      "translations": {
        "es": {
          "commonName": "Naranja",
          "description": "Cítrico dulce de alto contenido de vitamina C, gran producción mundial de jugo y fresco."
        },
        "en": {
          "commonName": "Sweet Orange",
          "description": "Classic sweet citrus rich in vitamin C, leading global fresh and juice market."
        }
      },
      "varieties": [
        {
          "name": "Valencia Late",
          "breederOrigin": "España / Azores",
          "brixMin": 11.0,
          "brixMax": 14.0,
          "acidityLevel": 8.0,
          "caliberStandard": "Calibre 64-88 (70-85mm)",
          "hexColorSample": "#EF6C00",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_c0b4b3dc_frutidex-orange-valencia-late.jpg",
          "translations": {
            "es": {
              "description": "La naranja más cultivada del mundo. Inmejorable rendimiento en jugo dulce y fresco.",
              "skinColorDescription": "Naranja intenso liso"
            },
            "en": {
              "description": "The world's foremost juice and table orange. Outstanding juice yield and sugar-acid balance.",
              "skinColorDescription": "Deep orange smooth rind"
            }
          },
          "harvestWindows": [
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 14,
              "endWeek": 28,
              "regionName": "Valencia y Sevilla"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 34,
              "endWeek": 44,
              "regionName": "Valle Central (Metropolitana y O'Higgins)"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 12,
              "endWeek": 26,
              "regionName": "Florida y California"
            },
            {
              "country": "Brasil",
              "countryCode": "BR",
              "hemisphere": 1,
              "startWeek": 26,
              "endWeek": 46,
              "regionName": "São Paulo Citrus Belt"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 44,
              "endWeek": 24,
              "regionName": "Veracruz y Tamaulipas"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 32,
              "endWeek": 44,
              "regionName": "Entre Ríos y Corrientes"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 30,
              "endWeek": 42,
              "regionName": "Limpopo y Eastern Cape"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 10,
              "endWeek": 24,
              "regionName": "Sicilia y Calabria"
            },
            {
              "country": "Australia",
              "countryCode": "AU",
              "hemisphere": 1,
              "startWeek": 26,
              "endWeek": 40,
              "regionName": "Riverina y Riverland"
            }
          ]
        },
        {
          "name": "Navel Late",
          "breederOrigin": "España (Castellón)",
          "brixMin": 12.0,
          "brixMax": 15.5,
          "acidityLevel": 7.0,
          "caliberStandard": "Calibre 48-72 (75-90mm)",
          "hexColorSample": "#FF7A00",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_4c1689a0_frutidex-orange-navel-late.jpg",
          "translations": {
            "es": {
              "description": "Naranja de mesa con ombligo. Pulpa muy tierna, sin semillas, jugo abundante y aroma floral.",
              "skinColorDescription": "Naranja pálido a dorado fino"
            },
            "en": {
              "description": "Premier navel table orange. Seedless, extraordinarily tender pulp and sweet fragrance.",
              "skinColorDescription": "Fine textured golden orange"
            }
          },
          "harvestWindows": [
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 4,
              "endWeek": 18,
              "regionName": "Comunidad Valenciana"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 26,
              "endWeek": 36,
              "regionName": "Coquimbo y Valparaíso"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 48,
              "endWeek": 14,
              "regionName": "San Joaquin Valley (CA)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 24,
              "endWeek": 34,
              "regionName": "San Pedro (Buenos Aires)"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 40,
              "endWeek": 8,
              "regionName": "Veracruz"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 24,
              "endWeek": 34,
              "regionName": "Sundays River Valley"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 46,
              "endWeek": 12,
              "regionName": "Sicilia"
            }
          ]
        }
      ]
    },
    {
      "id": 11,
      "scientificName": "Citrus limon",
      "iconName": "lemon",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_f7ec8411_atlas-lemon.webp",
      "faoCropId": "0198",
      "translations": {
        "es": {
          "commonName": "Limón",
          "description": "Cítrico ácido de cáscara aromática, uso culinario, agroindustrial y fresco universal."
        },
        "en": {
          "commonName": "Lemon",
          "description": "Acidic citrus fruit with fragrant peel, indispensable for culinary and industrial use."
        }
      },
      "varieties": [
        {
          "name": "Eureka",
          "breederOrigin": "EE.UU. (California)",
          "brixMin": 7.5,
          "brixMax": 9.5,
          "acidityLevel": 50.0,
          "caliberStandard": "Calibre 95-140 (55-68mm)",
          "hexColorSample": "#F9A825",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_4f6547c2_frutidex-lemon-eureka.jpg",
          "translations": {
            "es": {
              "description": "Variedad de limón amarillo por excelencia. Floración casi continua, jugo abundante y piel fina.",
              "skinColorDescription": "Amarillo canario brillante"
            },
            "en": {
              "description": "The classic commercial lemon. High juice content, seedless or low seed, thin smooth rind.",
              "skinColorDescription": "Bright canary yellow"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 20,
              "endWeek": 46,
              "regionName": "Coquimbo y Valparaíso"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 14,
              "endWeek": 42,
              "regionName": "Tucumán"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 40,
              "endWeek": 18,
              "regionName": "Murcia y Alicante"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 42,
              "endWeek": 18,
              "regionName": "Ventura County (California)"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Colima y Michoacán"
            },
            {
              "country": "Brasil",
              "countryCode": "BR",
              "hemisphere": 1,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "São Paulo (Bebedouro)"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Sicilia y Campania (Sorrento)"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 16,
              "endWeek": 36,
              "regionName": "Eastern Cape (Sundays River)"
            },
            {
              "country": "Colombia",
              "countryCode": "CO",
              "hemisphere": 2,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Santander y Caldas"
            }
          ]
        },
        {
          "name": "Fino (Primofiori)",
          "breederOrigin": "España",
          "brixMin": 7.0,
          "brixMax": 9.0,
          "acidityLevel": 52.0,
          "caliberStandard": "Calibre 110-150 (53-65mm)",
          "hexColorSample": "#FBC02D",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_e5a4d90c_frutidex-lemon-fino-primofiori.jpg",
          "translations": {
            "es": {
              "description": "El limón más representativo de la cuenca mediterránea. Corteza fina, lisa y muy alto rendimiento en zumo.",
              "skinColorDescription": "Amarillo pálido liso"
            },
            "en": {
              "description": "Dominant Mediterranean variety. Smooth thin peel and exceptionally high juice ratio.",
              "skinColorDescription": "Smooth pale yellow"
            }
          },
          "harvestWindows": [
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 38,
              "endWeek": 8,
              "regionName": "Murcia (Valle del Segura)"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 18,
              "endWeek": 30,
              "regionName": "Región Metropolitana y O'Higgins"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Veracruz (Martínez de la Torre)"
            },
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Piura (Chulucanas y Olmos)"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 42,
              "endWeek": 20,
              "regionName": "Sicilia (Siracusa)"
            }
          ]
        }
      ]
    },
    {
      "id": 12,
      "scientificName": "Citrus reticulata",
      "iconName": "mandarin",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_c15fb8f2_atlas-mandarin.webp",
      "faoCropId": "0214",
      "translations": {
        "es": {
          "commonName": "Mandarina / Clementina",
          "description": "Cítrico fácil de pelar, segmentos dulces sin pepas de altísima demanda global."
        },
        "en": {
          "commonName": "Mandarin / Tangerine",
          "description": "Easy-peeler citrus with sweet seedless segments and global market growth."
        }
      },
      "varieties": [
        {
          "name": "W. Murcott (Nadorcott)",
          "breederOrigin": "Marruecos",
          "brixMin": 12.0,
          "brixMax": 15.5,
          "acidityLevel": 9.0,
          "caliberStandard": "Calibre 1-3 (54-68mm)",
          "hexColorSample": "#FF9800",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_c595217d_frutidex-mandarin-w-murcott-nadorcott.jpg",
          "translations": {
            "es": {
              "description": "La mandarina tardía más valorada en exportación. Color naranja rojizo intenso, dulzura extrema.",
              "skinColorDescription": "Naranja rojizo brillante"
            },
            "en": {
              "description": "Premium late mandarin. Deep reddish-orange color, exceptional sweetness and easy peeling.",
              "skinColorDescription": "Intense reddish orange"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 32,
              "endWeek": 42,
              "regionName": "Coquimbo y O'Higgins"
            },
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 24,
              "endWeek": 36,
              "regionName": "Ica y Lima"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 3,
              "endWeek": 15,
              "regionName": "Comunidad Valenciana"
            },
            {
              "country": "Marruecos",
              "countryCode": "MA",
              "hemisphere": 2,
              "startWeek": 2,
              "endWeek": 16,
              "regionName": "Souss-Massa y Berkane"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 26,
              "endWeek": 36,
              "regionName": "Western Cape y Citrusdal"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 26,
              "endWeek": 38,
              "regionName": "Entre Ríos y Salta"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 44,
              "endWeek": 8,
              "regionName": "Veracruz y Puebla"
            }
          ]
        },
        {
          "name": "Tango",
          "breederOrigin": "EE.UU. (UC Riverside)",
          "brixMin": 12.5,
          "brixMax": 16.0,
          "acidityLevel": 8.5,
          "caliberStandard": "Calibre 1-2 (56-70mm)",
          "hexColorSample": "#F57C00",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023356_750e88ed_frutidex-mandarin-tango.jpg",
          "translations": {
            "es": {
              "description": "Mutación estéril de Murcott. 100% libre de semillas incluso con abejas y polinización cruzada.",
              "skinColorDescription": "Naranja vivo liso"
            },
            "en": {
              "description": "Irradiated mutation of Murcott. 100% seedless under all pollination conditions.",
              "skinColorDescription": "Vivid smooth orange"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 30,
              "endWeek": 40,
              "regionName": "Valle Central"
            },
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 22,
              "endWeek": 34,
              "regionName": "Ica y Huaral"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 4,
              "endWeek": 16,
              "regionName": "Valencia y Sevilla"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 4,
              "endWeek": 18,
              "regionName": "California"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 2,
              "endWeek": 12,
              "regionName": "Sicilia y Calabria"
            }
          ]
        },
        {
          "name": "Clemenules",
          "breederOrigin": "España (Nules)",
          "brixMin": 11.0,
          "brixMax": 14.0,
          "acidityLevel": 8.0,
          "caliberStandard": "Calibre 1-3 (55-65mm)",
          "hexColorSample": "#FFA726",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_070c5f0a_frutidex-mandarin-clemenules.jpg",
          "translations": {
            "es": {
              "description": "La reina de las clementinas de media estación. Fácil de pelar, sin pepas, pulpa tierna y muy jugosa.",
              "skinColorDescription": "Naranja brillante con glándulas marcadas"
            },
            "en": {
              "description": "The queen of mid-season clementines. Easy peel, juicy seedless segments.",
              "skinColorDescription": "Bright orange with prominent oil glands"
            }
          },
          "harvestWindows": [
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 44,
              "endWeek": 3,
              "regionName": "Castellón y Valencia"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 18,
              "endWeek": 28,
              "regionName": "Coquimbo (Limarí)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 18,
              "endWeek": 28,
              "regionName": "Entre Ríos (Concordia)"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 42,
              "endWeek": 4,
              "regionName": "Tamaulipas y Nuevo León"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 44,
              "endWeek": 4,
              "regionName": "Calabria y Basilicata"
            }
          ]
        }
      ]
    },
    {
      "id": 13,
      "scientificName": "Mangifera indica",
      "iconName": "mango",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_7f6e21fa_atlas-mango.webp",
      "faoCropId": "0215",
      "translations": {
        "es": {
          "commonName": "Mango",
          "description": "Fruto tropical de pulpa dorada aromática, alto dulzor y textura sedosa."
        },
        "en": {
          "commonName": "Mango",
          "description": "King of tropical fruits with juicy golden flesh, rich sweetness, and silky texture."
        }
      },
      "varieties": [
        {
          "name": "Kent",
          "breederOrigin": "EE.UU. (Florida)",
          "brixMin": 15.0,
          "brixMax": 19.0,
          "acidityLevel": 3.0,
          "caliberStandard": "Calibre 6-12 (400-650g)",
          "hexColorSample": "#FFA000",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_a8797a8d_frutidex-mango-kent.jpg",
          "translations": {
            "es": {
              "description": "Variedad sin fibra de pulpa tierna y muy dulce. El estándar de calidad en Europa y EE.UU.",
              "skinColorDescription": "Verde con rubor rojo intenso"
            },
            "en": {
              "description": "Fiberless, rich sweet flavor with melt-in-the-mouth texture. Leading export variety.",
              "skinColorDescription": "Greenish-yellow with rich red blush"
            }
          },
          "harvestWindows": [
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 46,
              "endWeek": 12,
              "regionName": "Piura (Valle del Chira)"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 22,
              "endWeek": 36,
              "regionName": "Sinaloa y Nayarit"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 36,
              "endWeek": 44,
              "regionName": "Málaga (La Axarquía)"
            },
            {
              "country": "Brasil",
              "countryCode": "BR",
              "hemisphere": 1,
              "startWeek": 36,
              "endWeek": 50,
              "regionName": "Bahía (Juazeiro) y Petrolina"
            },
            {
              "country": "Colombia",
              "countryCode": "CO",
              "hemisphere": 2,
              "startWeek": 44,
              "endWeek": 4,
              "regionName": "Tolima y Cundinamarca"
            },
            {
              "country": "Ecuador",
              "countryCode": "EC",
              "hemisphere": 1,
              "startWeek": 42,
              "endWeek": 2,
              "regionName": "Guayas"
            }
          ]
        },
        {
          "name": "Tommy Atkins",
          "breederOrigin": "EE.UU. (Florida)",
          "brixMin": 13.0,
          "brixMax": 16.0,
          "acidityLevel": 4.5,
          "caliberStandard": "Calibre 7-12 (400-600g)",
          "hexColorSample": "#D84315",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_e72824d8_frutidex-mango-tommy-atkins.jpg",
          "translations": {
            "es": {
              "description": "Variedad temprana de gran vistosidad comercial, piel roja brillante y máxima firmeza de transporte.",
              "skinColorDescription": "Rojo púrpura casi completo"
            },
            "en": {
              "description": "Early commercial standard with striking red color and long transport durability.",
              "skinColorDescription": "Solid dark red to purple blush"
            }
          },
          "harvestWindows": [
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 44,
              "endWeek": 4,
              "regionName": "Piura y Lambayeque"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 18,
              "endWeek": 30,
              "regionName": "Michoacán y Jalisco"
            },
            {
              "country": "Brasil",
              "countryCode": "BR",
              "hemisphere": 1,
              "startWeek": 40,
              "endWeek": 50,
              "regionName": "Valle de San Francisco"
            },
            {
              "country": "Colombia",
              "countryCode": "CO",
              "hemisphere": 2,
              "startWeek": 18,
              "endWeek": 34,
              "regionName": "Tolima y Cundinamarca"
            },
            {
              "country": "Ecuador",
              "countryCode": "EC",
              "hemisphere": 1,
              "startWeek": 40,
              "endWeek": 52,
              "regionName": "Guayas"
            }
          ]
        }
      ]
    },
    {
      "id": 14,
      "scientificName": "Fragaria x ananassa",
      "iconName": "strawberry",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_a3f708f2_atlas-strawberry.webp",
      "faoCropId": "0333",
      "translations": {
        "es": {
          "commonName": "Frutilla / Fresa",
          "description": "Baya roja cónica aromática, consumo en fresco y agroindustria de postres."
        },
        "en": {
          "commonName": "Strawberry",
          "description": "Conical red aggregate fruit loved globally for sweet aroma and fresh snacking."
        }
      },
      "varieties": [
        {
          "name": "San Andreas",
          "breederOrigin": "EE.UU. (UC Davis)",
          "brixMin": 9.0,
          "brixMax": 12.0,
          "acidityLevel": 7.5,
          "caliberStandard": "Calibre Extra (25-35g)",
          "hexColorSample": "#C2185B",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_46d939b7_frutidex-strawberry-monterey.jpg",
          "translations": {
            "es": {
              "description": "Variedad refloreciente de día neutro. Frutos cónicos firmes, color rojo brillante y buen sabor.",
              "skinColorDescription": "Rojo carmesí brillante"
            },
            "en": {
              "description": "Day-neutral variety producing uniformly conical fruit with high firmness.",
              "skinColorDescription": "Bright glossy red"
            }
          },
          "harvestWindows": [
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 4,
              "endWeek": 22,
              "regionName": "Huelva (Andalucía)"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 40,
              "endWeek": 16,
              "regionName": "San Pedro de Melipilla"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 10,
              "endWeek": 44,
              "regionName": "Watsonville y Salinas (CA)"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 42,
              "endWeek": 18,
              "regionName": "Michoacán (Zamora y Jacona)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 36,
              "endWeek": 50,
              "regionName": "Santa Fe (Coronda) y Tucumán (Lules)"
            }
          ]
        },
        {
          "name": "Monterey",
          "breederOrigin": "EE.UU. (UC Davis)",
          "brixMin": 10.0,
          "brixMax": 13.5,
          "acidityLevel": 6.8,
          "caliberStandard": "Calibre Extra (28-38g)",
          "hexColorSample": "#AD1457",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023356_837bf9a0_frutidex-strawberry-monterey.jpg",
          "translations": {
            "es": {
              "description": "Frutilla de sabor sobresaliente y dulzor acentuado. Fruto grande y ligeramente alargado.",
              "skinColorDescription": "Rojo intenso aterciopelado"
            },
            "en": {
              "description": "Outstanding sweet flavor profile with distinct berry aroma. Large conical fruit.",
              "skinColorDescription": "Deep rich red"
            }
          },
          "harvestWindows": [
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 2,
              "endWeek": 20,
              "regionName": "Huelva"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 38,
              "endWeek": 14,
              "regionName": "Maule y Melipilla"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 12,
              "endWeek": 42,
              "regionName": "California"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 40,
              "endWeek": 16,
              "regionName": "Guanajuato (Irapuato)"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 34,
              "endWeek": 48,
              "regionName": "Buenos Aires (Mar del Plata)"
            }
          ]
        }
      ]
    },
    {
      "id": 15,
      "scientificName": "Musa paradisiaca",
      "iconName": "banana",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_bbc01002_atlas-banana.webp",
      "faoCropId": "0023",
      "translations": {
        "es": {
          "commonName": "Plátano / Banana",
          "description": "Fruta tropical rica en potasio y carbohidratos, el fruto más consumido del planeta."
        },
        "en": {
          "commonName": "Banana",
          "description": "The world's most consumed fruit, packed with potassium, energy and sweet taste."
        }
      },
      "varieties": [
        {
          "name": "Cavendish",
          "breederOrigin": "Reino Unido / Chatsworth",
          "brixMin": 19.0,
          "brixMax": 24.0,
          "acidityLevel": 3.5,
          "caliberStandard": "Calibre 39-47 (20-22cm)",
          "hexColorSample": "#FBC02D",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_35ce36b8_frutidex-banana-cavendish.jpg",
          "translations": {
            "es": {
              "description": "El cultivar estándar del comercio mundial. Resistencia a la manipulación y textura suave.",
              "skinColorDescription": "Amarillo oro al madurar"
            },
            "en": {
              "description": "The global benchmark export cultivar. Excellent shipping durability and smooth flesh.",
              "skinColorDescription": "Bright golden yellow"
            }
          },
          "harvestWindows": [
            {
              "country": "Ecuador",
              "countryCode": "EC",
              "hemisphere": 1,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Guayas, Los Ríos y El Oro (Todo el año)"
            },
            {
              "country": "Colombia",
              "countryCode": "CO",
              "hemisphere": 2,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Urabá y Magdalena (Todo el año)"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Islas Canarias (Todo el año)"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Chiapas (Tapachula) y Tabasco (Teapa)"
            },
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Piura (Valle del Chira - Orgánico)"
            },
            {
              "country": "Brasil",
              "countryCode": "BR",
              "hemisphere": 1,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "São Paulo (Vale do Ribeira) y Bahía"
            }
          ]
        },
        {
          "name": "Williams",
          "breederOrigin": "Australia",
          "brixMin": 20.0,
          "brixMax": 24.5,
          "acidityLevel": 3.2,
          "caliberStandard": "Calibre 42-48 (22-25cm)",
          "hexColorSample": "#F9A825",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_48453430_frutidex-banana-williams.jpg",
          "translations": {
            "es": {
              "description": "Subclon de Cavendish de porte más robusto. Dedos más largos y excelente tolerancia al viento.",
              "skinColorDescription": "Amarillo canario brillante"
            },
            "en": {
              "description": "Robust Cavendish sub-clone. Longer fingers and excellent wind resistance.",
              "skinColorDescription": "Canary yellow when ripe"
            }
          },
          "harvestWindows": [
            {
              "country": "Ecuador",
              "countryCode": "EC",
              "hemisphere": 1,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Los Ríos (Todo el año)"
            },
            {
              "country": "Colombia",
              "countryCode": "CO",
              "hemisphere": 2,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Magdalena"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Chiapas y Veracruz"
            },
            {
              "country": "Brasil",
              "countryCode": "BR",
              "hemisphere": 1,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Santa Catarina y São Paulo"
            }
          ]
        }
      ]
    },
    {
      "id": 16,
      "scientificName": "Ananas comosus",
      "iconName": "pineapple",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_53151277_atlas-pineapple.webp",
      "faoCropId": "0274",
      "translations": {
        "es": {
          "commonName": "Piña / Ananá",
          "description": "Infrutescencia tropical jugosa, dulce y refrescante, rica en bromelina."
        },
        "en": {
          "commonName": "Pineapple",
          "description": "Juicy tropical composite fruit with intense sweet-tart flavor and digestive enzymes."
        }
      },
      "varieties": [
        {
          "name": "MD-2 (Golden Sweet)",
          "breederOrigin": "Costa Rica / PRI",
          "brixMin": 14.0,
          "brixMax": 17.5,
          "acidityLevel": 5.0,
          "caliberStandard": "Calibre 6-10 (1.5-2.2kg)",
          "hexColorSample": "#E65100",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_f7e5febb_frutidex-pineapple-md-2-golden-sweet.jpg",
          "translations": {
            "es": {
              "description": "La piña dorada extra dulce. Pulpa amarilla translúcida y cuatro veces más vitamina C.",
              "skinColorDescription": "Amarillo dorado brillante"
            },
            "en": {
              "description": "Extra sweet golden pineapple. Golden pulp, uniform sweetness, and low acidity.",
              "skinColorDescription": "Golden orange-yellow"
            }
          },
          "harvestWindows": [
            {
              "country": "Colombia",
              "countryCode": "CO",
              "hemisphere": 2,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Valle del Cauca y Santander"
            },
            {
              "country": "Ecuador",
              "countryCode": "EC",
              "hemisphere": 1,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Santo Domingo y Los Ríos"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Veracruz (Isla y Juan Rodríguez Clara)"
            },
            {
              "country": "Brasil",
              "countryCode": "BR",
              "hemisphere": 1,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "Pará y Bahía"
            }
          ]
        },
        {
          "name": "Queen Victoria",
          "breederOrigin": "Sudáfrica / Isla Reunión",
          "brixMin": 15.0,
          "brixMax": 19.0,
          "acidityLevel": 6.5,
          "caliberStandard": "Calibre 10-14 (0.8-1.2kg)",
          "hexColorSample": "#FF8F00",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_74cd59c1_frutidex-pineapple-queen-victoria.jpg",
          "translations": {
            "es": {
              "description": "Piña miniatura gourmet de pulpa amarillo azafrán, corazón blando comestible y perfume floral embriagador.",
              "skinColorDescription": "Dorado cobrizo cálido"
            },
            "en": {
              "description": "Gourmet baby pineapple with saffron yellow pulp, edible tender core, and exquisite floral perfume.",
              "skinColorDescription": "Warm coppery gold"
            }
          },
          "harvestWindows": [
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 1,
              "endWeek": 52,
              "regionName": "KwaZulu-Natal y Eastern Cape"
            },
            {
              "country": "Australia",
              "countryCode": "AU",
              "hemisphere": 1,
              "startWeek": 44,
              "endWeek": 18,
              "regionName": "Queensland"
            }
          ]
        }
      ]
    },
    {
      "id": 17,
      "scientificName": "Ficus carica",
      "iconName": "fig",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_029f35f1_atlas-fig.webp",
      "faoCropId": "0139",
      "translations": {
        "es": {
          "commonName": "Higo",
          "description": "Sicono carnoso y meloso milenario del Mediterráneo, consumo fresco y seco."
        },
        "en": {
          "commonName": "Fig",
          "description": "Ancient Mediterranean syconium fruit with honey-like sweet pulp and delicate crunch."
        }
      },
      "varieties": [
        {
          "name": "Cuello de Dama (Black Mission)",
          "breederOrigin": "España / Mediterráneo",
          "brixMin": 18.0,
          "brixMax": 25.0,
          "acidityLevel": 2.5,
          "caliberStandard": "35-45mm",
          "hexColorSample": "#6A1B9A",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023356_5e69b6b3_frutidex-fig-cuello-de-dama-black-mission.jpg",
          "translations": {
            "es": {
              "description": "Higo negro de pulpa roja acaramelada. Considerado el más fino y dulce del mundo.",
              "skinColorDescription": "Púrpura muy oscuro a negro"
            },
            "en": {
              "description": "Richly sweet black fig with strawberry-red pulp and chewy honeyed texture.",
              "skinColorDescription": "Deep purple to black"
            }
          },
          "harvestWindows": [
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 32,
              "endWeek": 42,
              "regionName": "Extremadura y Toledo"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 3,
              "endWeek": 12,
              "regionName": "Región Metropolitana (Tiltil)"
            },
            {
              "country": "Turquía",
              "countryCode": "TR",
              "hemisphere": 2,
              "startWeek": 33,
              "endWeek": 41,
              "regionName": "Aydin y Egeo"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 20,
              "endWeek": 34,
              "regionName": "Morelos y Puebla"
            },
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 1,
              "endWeek": 12,
              "regionName": "Arequipa e Ica"
            }
          ]
        },
        {
          "name": "Brown Turkey",
          "breederOrigin": "Mediterráneo / Reino Unido",
          "brixMin": 16.0,
          "brixMax": 21.0,
          "acidityLevel": 3.0,
          "caliberStandard": "40-52mm",
          "hexColorSample": "#512DA8",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_90821b81_frutidex-fig-brown-turkey.jpg",
          "translations": {
            "es": {
              "description": "Variedad bifera de frutos grandes con pulpa rosada de sabor suave. Gran resistencia al frío.",
              "skinColorDescription": "Marrón cobrizo con toques púrpuras"
            },
            "en": {
              "description": "Hardy, reliable variety with copper-brown skin and amber-pink flesh.",
              "skinColorDescription": "Copper brown to purplish"
            }
          },
          "harvestWindows": [
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 30,
              "endWeek": 40,
              "regionName": "Andalucía y Levante"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 1,
              "endWeek": 10,
              "regionName": "Valle Central"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 28,
              "endWeek": 38,
              "regionName": "California y Texas"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 22,
              "endWeek": 38,
              "regionName": "Baja California Sur (Vizcaíno) y Puebla"
            }
          ]
        }
      ]
    },
    {
      "id": 18,
      "scientificName": "Olea europaea",
      "iconName": "olive",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_2fde590a_atlas-olive.webp",
      "faoCropId": "0245",
      "translations": {
        "es": {
          "commonName": "Olivo / Aceituna",
          "description": "Fruto oleaginoso emblemático de la cuenca mediterránea, aceite virgen extra y mesa."
        },
        "en": {
          "commonName": "Olive",
          "description": "Iconic Mediterranean drupe produced for extra virgin olive oil and table consumption."
        }
      },
      "varieties": [
        {
          "name": "Arbequina",
          "breederOrigin": "España (Cataluña)",
          "brixMin": 16.0,
          "brixMax": 22.0,
          "acidityLevel": 0.2,
          "caliberStandard": "Pequeño (1-2g)",
          "hexColorSample": "#558B2F",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_f241cb79_frutidex-olive-arbequina.jpg",
          "translations": {
            "es": {
              "description": "Variedad reina del cultivo superintensivo. Aceite muy frutado, aromático, sin amargor.",
              "skinColorDescription": "Verde amarillento a violáceo negro"
            },
            "en": {
              "description": "Premier high-density grove olive. Delivers mild, fruity and sweetly aromatic oil.",
              "skinColorDescription": "Green to dark purple at harvest"
            }
          },
          "harvestWindows": [
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 42,
              "endWeek": 51,
              "regionName": "Andalucía y Cataluña"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 17,
              "endWeek": 26,
              "regionName": "Valle del Huasco y Maule"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 16,
              "endWeek": 25,
              "regionName": "Catamarca y La Rioja"
            },
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 16,
              "endWeek": 24,
              "regionName": "Tacna (La Yarada) y Arequipa"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 40,
              "endWeek": 48,
              "regionName": "Toscana y Umbría"
            }
          ]
        },
        {
          "name": "Picual",
          "breederOrigin": "España (Jaén)",
          "brixMin": 15.0,
          "brixMax": 20.0,
          "acidityLevel": 0.3,
          "caliberStandard": "Mediano (2.5-3.5g)",
          "hexColorSample": "#33691E",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023356_049f2dc7_frutidex-olive-picual.jpg",
          "translations": {
            "es": {
              "description": "La variedad de olivo más extendida del planeta. Aceite con altísima estabilidad y polifenoles.",
              "skinColorDescription": "Negro brillante en madurez"
            },
            "en": {
              "description": "The world's most planted olive. Exceptionally high polyphenol and oleic acid content.",
              "skinColorDescription": "Glossy black when fully ripe"
            }
          },
          "harvestWindows": [
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 44,
              "endWeek": 52,
              "regionName": "Jaén y Córdoba (Andalucía)"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 18,
              "endWeek": 28,
              "regionName": "O'Higgins y Maule"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 18,
              "endWeek": 26,
              "regionName": "Mendoza y San Juan"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 42,
              "endWeek": 50,
              "regionName": "Puglia y Calabria"
            }
          ]
        }
      ]
    },
    {
      "id": 19,
      "scientificName": "Prunus dulcis",
      "iconName": "almond",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_421760cc_atlas-almond.webp",
      "faoCropId": "0006",
      "translations": {
        "es": {
          "commonName": "Almendra",
          "description": "Fruto seco de alto valor calórico, proteínas y aceites monoinsaturados esenciales."
        },
        "en": {
          "commonName": "Almond",
          "description": "World-leading tree nut packed with protein, vitamin E, and heart-healthy lipids."
        }
      },
      "varieties": [
        {
          "name": "Nonpareil",
          "breederOrigin": "EE.UU. (California)",
          "brixMin": 4.0,
          "brixMax": 6.0,
          "acidityLevel": 1.0,
          "caliberStandard": "Calibre 23-25 (pepitas/onza)",
          "hexColorSample": "#8D6E63",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_bb3f7fd7_frutidex-almond-guara.jpg",
          "translations": {
            "es": {
              "description": "La almendra más cotizada del mercado global. Cáscara blanda de fácil quebrado y pepa dulce.",
              "skinColorDescription": "Cáscara clara y semilla café canela"
            },
            "en": {
              "description": "The gold standard California almond. Paper-thin shell and sweet, smooth kernel.",
              "skinColorDescription": "Light tan shell, cinnamon kernel"
            }
          },
          "harvestWindows": [
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 32,
              "endWeek": 38,
              "regionName": "Central Valley (California)"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 34,
              "endWeek": 40,
              "regionName": "Andalucía y Aragón"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 7,
              "endWeek": 12,
              "regionName": "Región de O'Higgins y Metropolitana"
            },
            {
              "country": "Australia",
              "countryCode": "AU",
              "hemisphere": 1,
              "startWeek": 6,
              "endWeek": 12,
              "regionName": "Riverina y Murray Valley"
            }
          ]
        },
        {
          "name": "Guara",
          "breederOrigin": "España (CITA Aragón)",
          "brixMin": 4.5,
          "brixMax": 6.5,
          "acidityLevel": 1.1,
          "caliberStandard": "Calibre 25-27",
          "hexColorSample": "#6D4C41",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_bb3f7fd7_frutidex-almond-guara.jpg",
          "translations": {
            "es": {
              "description": "Variedad autofértil de floración tardía que esquiva las heladas primaverales. Pepa sabrosa y cáscara dura.",
              "skinColorDescription": "Cáscara semidura marrón"
            },
            "en": {
              "description": "Late-blooming self-fertile Spanish variety avoiding spring frosts. Hearty flavor.",
              "skinColorDescription": "Hard brown shell, plump kernel"
            }
          },
          "harvestWindows": [
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 35,
              "endWeek": 41,
              "regionName": "Aragón y Castilla-La Mancha"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 8,
              "endWeek": 13,
              "regionName": "Valle Central"
            },
            {
              "country": "Portugal",
              "countryCode": "PT",
              "hemisphere": 2,
              "startWeek": 33,
              "endWeek": 38,
              "regionName": "Alentejo"
            }
          ]
        }
      ]
    },
    {
      "id": 20,
      "scientificName": "Citrus paradisi",
      "iconName": "grapefruit",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_221bec69_atlas-grapefruit.webp",
      "faoCropId": "0152",
      "translations": {
        "es": {
          "commonName": "Pomelo / Toronja",
          "description": "Cítrico de gran tamaño, pulpa rubí o rosada, refrescante sabor agridulce."
        },
        "en": {
          "commonName": "Grapefruit",
          "description": "Large citrus fruit with pink or ruby pulp, refreshing bittersweet tangy flavor."
        }
      },
      "varieties": [
        {
          "name": "Star Ruby",
          "breederOrigin": "EE.UU. (Texas)",
          "brixMin": 9.5,
          "brixMax": 13.0,
          "acidityLevel": 16.0,
          "caliberStandard": "Calibre 32-48 (85-105mm)",
          "hexColorSample": "#F06292",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_c859c191_frutidex-grapefruit-star-ruby.jpg",
          "translations": {
            "es": {
              "description": "El pomelo de color rojo más intenso. Prácticamente sin semillas, piel fina y jugo dulce.",
              "skinColorDescription": "Amarillo con rubor rosado a rojo intenso"
            },
            "en": {
              "description": "The deepest red-fleshed grapefruit. Virtually seedless with thin skin and sweet juice.",
              "skinColorDescription": "Yellow with deep ruby blush"
            }
          },
          "harvestWindows": [
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 40,
              "endWeek": 18,
              "regionName": "Rio Grande Valley TX y Florida"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 15,
              "endWeek": 28,
              "regionName": "Limpopo y Mpumalanga"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 42,
              "endWeek": 14,
              "regionName": "Murcia y Valencia"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 40,
              "endWeek": 14,
              "regionName": "Tamaulipas (Victoria) y Veracruz"
            }
          ]
        },
        {
          "name": "Rio Red",
          "breederOrigin": "EE.UU. (Texas A&M)",
          "brixMin": 10.0,
          "brixMax": 13.5,
          "acidityLevel": 15.0,
          "caliberStandard": "Calibre 36-48 (85-100mm)",
          "hexColorSample": "#E91E63",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_7851a38b_frutidex-grapefruit-rio-red.jpg",
          "translations": {
            "es": {
              "description": "Pomelo rubí de pulpa carnosa y excelente balance ácido/dulce. Gran aguante en el árbol.",
              "skinColorDescription": "Amarillo claro con rubor rosáceo"
            },
            "en": {
              "description": "Ruby-red grapefruit with high juice content and longer tree storage life.",
              "skinColorDescription": "Light yellow with soft pink blush"
            }
          },
          "harvestWindows": [
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 42,
              "endWeek": 16,
              "regionName": "Texas y Florida"
            },
            {
              "country": "Sudáfrica",
              "countryCode": "ZA",
              "hemisphere": 1,
              "startWeek": 16,
              "endWeek": 29,
              "regionName": "Mpumalanga"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 38,
              "endWeek": 16,
              "regionName": "Tamaulipas y Nuevo León"
            }
          ]
        }
      ]
    },
    {
      "id": 21,
      "scientificName": "Actinidia deliciosa",
      "iconName": "kiwi",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_c2aedd50_atlas-kiwi.webp",
      "faoCropId": "0178",
      "translations": {
        "es": {
          "commonName": "Kiwi",
          "description": "Baya ovalada de piel vellosa parda y pulpa esmeralda o dorada, excepcional fuente de vitamina C, potasio y actinidina."
        },
        "en": {
          "commonName": "Kiwifruit",
          "description": "Oval berry with fuzzy brown skin and emerald or golden flesh, exceptional source of vitamin C, potassium, and actinidin."
        }
      },
      "varieties": [
        {
          "name": "Hayward",
          "breederOrigin": "Nueva Zelanda (Hayward Wright)",
          "brixMin": 12.5,
          "brixMax": 16.5,
          "acidityLevel": 11.5,
          "caliberStandard": "Calibre 27-36 (95-125g)",
          "hexColorSample": "#5D7C2F",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_936f7248_frutidex-kiwi-hayward.jpg",
          "translations": {
            "es": {
              "description": "El cultivar verde más sembrado del mundo. Pulpa esmeralda brillante, sabor dulce y vivazmente ácido, extraordinaria aptitud de guarda frigorífica hasta 6 meses.",
              "skinColorDescription": "Piel marrón densamente vellosa y pulpa verde esmeralda"
            },
            "en": {
              "description": "The undisputed global green kiwifruit benchmark. Emerald green flesh, balanced sweet-tart flavor, and unmatched cold storage life up to 6 months.",
              "skinColorDescription": "Dense fuzzy brown skin with bright emerald green pulp"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 13,
              "endWeek": 18,
              "regionName": "Valle de Curicó, Maule y O'Higgins"
            },
            {
              "country": "Nueva Zelanda",
              "countryCode": "NZ",
              "hemisphere": 1,
              "startWeek": 14,
              "endWeek": 19,
              "regionName": "Bay of Plenty (Te Puke)"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 43,
              "endWeek": 48,
              "regionName": "Latina (Lazio) y Verona (Véneto)"
            },
            {
              "country": "Grecia",
              "countryCode": "GR",
              "hemisphere": 2,
              "startWeek": 42,
              "endWeek": 47,
              "regionName": "Pieria e Imathia (Macedonia Central)"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 41,
              "endWeek": 46,
              "regionName": "Central Valley (California)"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 44,
              "endWeek": 49,
              "regionName": "Galicia (Pontevedra) y Asturias"
            },
            {
              "country": "Francia",
              "countryCode": "FR",
              "hemisphere": 2,
              "startWeek": 43,
              "endWeek": 49,
              "regionName": "Landas y Valle del Garona"
            }
          ]
        },
        {
          "name": "SunGold (Zespri G3)",
          "breederOrigin": "Nueva Zelanda (Plant & Food Research)",
          "brixMin": 15.0,
          "brixMax": 19.5,
          "acidityLevel": 9.0,
          "caliberStandard": "Calibre 22-30 (110-150g)",
          "hexColorSample": "#F2BA38",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023356_f80b8b5c_frutidex-kiwi-sungold-zespri-g3.jpg",
          "translations": {
            "es": {
              "description": "Kiwi amarillo prémium de piel lisa y pico pronunciado. Pulpa dorada translúcida, dulzor tropical de baja acidez y el triple de vitamina C que una naranja.",
              "skinColorDescription": "Piel marrón bronce lisa sin vellosidades y pulpa amarillo dorada"
            },
            "en": {
              "description": "World-leading yellow kiwi club variety with smooth, hairless skin. Juicy golden pulp, intensely sweet tropical flavor, and 3x the vitamin C of an orange.",
              "skinColorDescription": "Smooth hairless bronze skin with golden yellow flesh"
            }
          },
          "harvestWindows": [
            {
              "country": "Nueva Zelanda",
              "countryCode": "NZ",
              "hemisphere": 1,
              "startWeek": 11,
              "endWeek": 16,
              "regionName": "Bay of Plenty, Hawke's Bay y Northland"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 10,
              "endWeek": 15,
              "regionName": "Región de O'Higgins y Maule"
            },
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 39,
              "endWeek": 44,
              "regionName": "Calabria, Basilicata y Lazio"
            }
          ]
        },
        {
          "name": "Dori",
          "breederOrigin": "Italia (Univ. de Bolonia y Udine)",
          "brixMin": 14.5,
          "brixMax": 18.0,
          "acidityLevel": 8.5,
          "caliberStandard": "Calibre 25-33 (100-135g)",
          "hexColorSample": "#E8B923",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_3dde0431_frutidex-kiwi-dori.jpg",
          "translations": {
            "es": {
              "description": "Variedad amarilla extra temprana que adelanta en 4 semanas la temporada de kiwis dorados. Forma alargada atractiva, coloración amarillo vivo y sabor miel.",
              "skinColorDescription": "Piel marrón brillante libre de pelos y pulpa amarillo luminoso"
            },
            "en": {
              "description": "Ultra-early yellow kiwifruit harvest window opening up the global golden kiwi season. Long silhouette, radiant yellow flesh, and honeyed aromatic taste.",
              "skinColorDescription": "Glossy light bronze hairless skin and radiant yellow pulp"
            }
          },
          "harvestWindows": [
            {
              "country": "Italia",
              "countryCode": "IT",
              "hemisphere": 2,
              "startWeek": 37,
              "endWeek": 41,
              "regionName": "Emilia-Romaña y Véneto"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 8,
              "endWeek": 12,
              "regionName": "Rancagua y San Fernando"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 38,
              "endWeek": 42,
              "regionName": "Valencia y Huelva"
            }
          ]
        }
      ]
    },
    {
      "id": 22,
      "scientificName": "Rubus idaeus",
      "iconName": "raspberry",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_7ee13f4c_atlas-raspberry.webp",
      "faoCropId": "0182",
      "translations": {
        "es": {
          "commonName": "Frambuesa",
          "description": "Fruta del bosque compuesta por drupéolas rojas aterciopeladas, perfume floral inconfundible y alto valor antioxidante."
        },
        "en": {
          "commonName": "Raspberry",
          "description": "Delicate aggregate cane berry formed of velvety red drupelets, intensely aromatic and rich in ellagic acid."
        }
      },
      "varieties": [
        {
          "name": "Heritage",
          "breederOrigin": "EE.UU. (Cornell Univ., Nueva York)",
          "brixMin": 9.0,
          "brixMax": 12.5,
          "acidityLevel": 14.0,
          "caliberStandard": "Calibre 2.5-3.5g",
          "hexColorSample": "#B71C1C",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_ef2290fb_frutidex-raspberry-adelita.jpg",
          "translations": {
            "es": {
              "description": "Variedad remontante clásica de enorme difusión agronómica. Fruto cónico firme, de sabor tradicional profundo, excelente para fresco y congelado IQF.",
              "skinColorDescription": "Rojo carmín brillante homogéneo"
            },
            "en": {
              "description": "Classic primocane-fruiting standard berry. Firm conic drupelets with deep traditional raspberry punch, suitable for fresh market and IQF freezing.",
              "skinColorDescription": "Bright uniform carmine red"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 46,
              "endWeek": 16,
              "regionName": "Maule (Linares y Parral) y Ñuble"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 42,
              "endWeek": 20,
              "regionName": "Jalisco, Michoacán y Baja California"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 24,
              "endWeek": 40,
              "regionName": "Watsonville y Salinas Valley (CA)"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 12,
              "endWeek": 24,
              "regionName": "Huelva (Andalucía)"
            },
            {
              "country": "Polonia",
              "countryCode": "PL",
              "hemisphere": 2,
              "startWeek": 30,
              "endWeek": 42,
              "regionName": "Lublin"
            }
          ]
        },
        {
          "name": "Meeker",
          "breederOrigin": "EE.UU. (Washington State Univ.)",
          "brixMin": 10.5,
          "brixMax": 13.5,
          "acidityLevel": 13.0,
          "caliberStandard": "Calibre 3.0-4.2g",
          "hexColorSample": "#880E4F",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_ef2290fb_frutidex-raspberry-adelita.jpg",
          "translations": {
            "es": {
              "description": "Variedad unífera de gran vigor. Fruto consistente con alto contenido de sólidos solubles y color rubí intenso, favorita de la industria de procesamiento.",
              "skinColorDescription": "Rojo rubí oscuro aterciopelado"
            },
            "en": {
              "description": "Vigorous floricane variety. Exceptionally high soluble solids, firm texture, and uniform deep ruby coloration preferred for premium packs.",
              "skinColorDescription": "Deep velvety ruby red"
            }
          },
          "harvestWindows": [
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 26,
              "endWeek": 30,
              "regionName": "Whatcom y Skagit County (Washington)"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 50,
              "endWeek": 4,
              "regionName": "Región de Los Ríos y Los Lagos"
            }
          ]
        },
        {
          "name": "Adelita",
          "breederOrigin": "España (Planasa, Huelva)",
          "brixMin": 10.0,
          "brixMax": 13.0,
          "acidityLevel": 11.5,
          "caliberStandard": "Calibre grande (4.5-6.0g)",
          "hexColorSample": "#C2185B",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_ef2290fb_frutidex-raspberry-adelita.jpg",
          "translations": {
            "es": {
              "description": "La frambuesa de club líder en exportación de contratemporada invernal. Frutos cónicos extra grandes, pulpa carnosa firme y larga vida poscosecha.",
              "skinColorDescription": "Rojo vivo luminoso atractivo"
            },
            "en": {
              "description": "Industry benchmark club variety for winter supply windows. Extra-large conical berries, superior firmness, and exceptional shelf life.",
              "skinColorDescription": "Luminous vivid bright red"
            }
          },
          "harvestWindows": [
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 44,
              "endWeek": 18,
              "regionName": "Huelva y Costa de la Luz"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 40,
              "endWeek": 16,
              "regionName": "Jalisco y Guanajuato"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 46,
              "endWeek": 14,
              "regionName": "Valle de Aconcagua y Central"
            },
            {
              "country": "Marruecos",
              "countryCode": "MA",
              "hemisphere": 2,
              "startWeek": 42,
              "endWeek": 16,
              "regionName": "Souss-Massa"
            }
          ]
        }
      ]
    },
    {
      "id": 23,
      "scientificName": "Punica granatum",
      "iconName": "pomegranate",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_9da7f837_atlas-pomegranate.webp",
      "faoCropId": "0210",
      "translations": {
        "es": {
          "commonName": "Granada",
          "description": "Fruto de corteza coriácea rojiza con arilos perlados llenos de jugo dulce-astringente, rico en punicalaginas y antioxidantes."
        },
        "en": {
          "commonName": "Pomegranate",
          "description": "Thick-rinded crown fruit loaded with glistening ruby arils, revered for sweet-tart juice and punicalagin polyphenols."
        }
      },
      "varieties": [
        {
          "name": "Wonderful",
          "breederOrigin": "EE.UU. (Florida / California)",
          "brixMin": 15.5,
          "brixMax": 18.5,
          "acidityLevel": 15.0,
          "caliberStandard": "Calibre 6-12 (350-550g)",
          "hexColorSample": "#A81C2B",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_be38bbb2_frutidex-pomegranate-wonderful.jpg",
          "translations": {
            "es": {
              "description": "El cultivar de granada más plantado a escala global. Piel rojo rubí intenso, arilos granate jugosos con sabor agridulce potente y hueso firme.",
              "skinColorDescription": "Rojo carmesí brillante sobre fondo amarillo"
            },
            "en": {
              "description": "The global benchmark pomegranate cultivar. Deep crimson rind, succulent dark ruby arils, and high-energy sweet-tart juice profile.",
              "skinColorDescription": "Deep crimson ruby rind"
            }
          },
          "harvestWindows": [
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 6,
              "endWeek": 18,
              "regionName": "Valle de Ica y Arequipa"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 11,
              "endWeek": 19,
              "regionName": "Ovalle (Coquimbo) y Atacama"
            },
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 39,
              "endWeek": 46,
              "regionName": "Alicante y Murcia"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 40,
              "endWeek": 48,
              "regionName": "San Joaquin Valley (California)"
            },
            {
              "country": "Turquía",
              "countryCode": "TR",
              "hemisphere": 2,
              "startWeek": 38,
              "endWeek": 45,
              "regionName": "Antalya y Çukurova"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 32,
              "endWeek": 40,
              "regionName": "Hidalgo (Valle del Mezquital) y Sonora"
            }
          ]
        },
        {
          "name": "Acco",
          "breederOrigin": "Israel (Volcani Center)",
          "brixMin": 14.0,
          "brixMax": 16.5,
          "acidityLevel": 7.0,
          "caliberStandard": "Calibre 8-14 (280-420g)",
          "hexColorSample": "#D32F2F",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_f56c38fe_frutidex-pomegranate-acco.jpg",
          "translations": {
            "es": {
              "description": "Variedad precoz que se recolecta hasta un mes antes que Wonderful. Coloración externa e interna roja muy temprana, semilla blanda y sabor dulce.",
              "skinColorDescription": "Rojo brillante homogéneo muy temprano"
            },
            "en": {
              "description": "Early-season export cultivar maturing four weeks ahead of Wonderful. Brilliant red blush, soft chewable seeds, and mild sweet acidity.",
              "skinColorDescription": "Uniform bright vivid red"
            }
          },
          "harvestWindows": [
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 34,
              "endWeek": 38,
              "regionName": "Comunidad Valenciana y Murcia"
            },
            {
              "country": "Perú",
              "countryCode": "PE",
              "hemisphere": 1,
              "startWeek": 4,
              "endWeek": 10,
              "regionName": "Piura e Ica"
            },
            {
              "country": "Turquía",
              "countryCode": "TR",
              "hemisphere": 2,
              "startWeek": 34,
              "endWeek": 40,
              "regionName": "Adana"
            }
          ]
        },
        {
          "name": "Mollar de Elche",
          "breederOrigin": "España (Alicante - DOP)",
          "brixMin": 14.5,
          "brixMax": 17.5,
          "acidityLevel": 3.5,
          "caliberStandard": "Calibre 6-10 (350-500g)",
          "hexColorSample": "#C62828",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_5f3b6fca_frutidex-pomegranate-mollar-de-elche.jpg",
          "translations": {
            "es": {
              "description": "La granada dulce con Denominación de Origen Protegida. Arilos de semilla blanda leñosa casi imperceptible al masticar, dulzor puro meloso y acidez mínima.",
              "skinColorDescription": "Color crema amarillento con rubor rosáceo"
            },
            "en": {
              "description": "Prestigious Protected Designation of Origin sweet pomegranate. Tender, imperceptible seeds and luscious honey sweetness with zero astringency.",
              "skinColorDescription": "Creamy yellowish background with delicate rose blush"
            }
          },
          "harvestWindows": [
            {
              "country": "España",
              "countryCode": "ES",
              "hemisphere": 2,
              "startWeek": 38,
              "endWeek": 44,
              "regionName": "Elche y Bajo Vinalopó (Alicante)"
            },
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 12,
              "endWeek": 18,
              "regionName": "Región Metropolitana y Valparaíso"
            }
          ]
        }
      ]
    },
    {
      "id": 24,
      "scientificName": "Juglans regia",
      "iconName": "walnut",
      "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_aff75d81_atlas-walnut.webp",
      "faoCropId": "0016",
      "translations": {
        "es": {
          "commonName": "Nuez de Nogal",
          "description": "Fruto seco de cáscara leñosa y semilla en forma de mariposa, líder mundial en ácido graso omega-3 vegetal y antioxidantes."
        },
        "en": {
          "commonName": "English Walnut",
          "description": "Tree nut with a woody shell and corrugated butterfly kernel, globally prized for omega-3 ALA content and shelf stability."
        }
      },
      "varieties": [
        {
          "name": "Chandler",
          "breederOrigin": "EE.UU. (Univ. de California Davis)",
          "brixMin": 3.5,
          "brixMax": 5.5,
          "acidityLevel": 0.8,
          "caliberStandard": "Calibre 32-36mm (Mariposa Extra Light)",
          "hexColorSample": "#795548",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023356_7f580d95_frutidex-walnut-chandler.jpg",
          "translations": {
            "es": {
              "description": "La reina indiscutida del mercado mundial de nueces. Cáscara delgada fácil de quebrar, rendimiento de pulpa mayor al 50% y color extra claro 'mariposa' altamente valorado.",
              "skinColorDescription": "Cáscara beige clara y pepa marfil extra light"
            },
            "en": {
              "description": "The undisputed global benchmark walnut variety. Thin easy-to-crack shell, kernel yield above 50%, and pearly extra-light butterfly meat.",
              "skinColorDescription": "Light tan shell with extra-light pearl kernel"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 12,
              "endWeek": 18,
              "regionName": "Región Metropolitana, O'Higgins y Valparaíso"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 38,
              "endWeek": 44,
              "regionName": "Sacramento y San Joaquin Valley (CA)"
            },
            {
              "country": "Francia",
              "countryCode": "FR",
              "hemisphere": 2,
              "startWeek": 39,
              "endWeek": 44,
              "regionName": "Grenoble y Perigord"
            },
            {
              "country": "Turquía",
              "countryCode": "TR",
              "hemisphere": 2,
              "startWeek": 38,
              "endWeek": 43,
              "regionName": "Egeo y Mármara"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 38,
              "endWeek": 46,
              "regionName": "Chihuahua (Casas Grandes) y Coahuila"
            },
            {
              "country": "Argentina",
              "countryCode": "AR",
              "hemisphere": 1,
              "startWeek": 12,
              "endWeek": 18,
              "regionName": "Catamarca, La Rioja y Mendoza"
            }
          ]
        },
        {
          "name": "Serr",
          "breederOrigin": "EE.UU. (UC Davis)",
          "brixMin": 3.0,
          "brixMax": 5.0,
          "acidityLevel": 0.9,
          "caliberStandard": "Calibre 34-38mm (Jumbo)",
          "hexColorSample": "#8D6E63",
          "imageUrl": "https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023356_beeaa7fe_frutidex-walnut-serr.jpg",
          "translations": {
            "es": {
              "description": "Variedad precoz de gran tamaño y cáscara dura perfectamente sellada. Excelente comportamiento para exportación con cáscara a mercados de Medio Oriente.",
              "skinColorDescription": "Cáscara rugosa marrón claro y mariposa ámbar claro"
            },
            "en": {
              "description": "Early harvest jumbo walnut with firmly sealed shell, preferred for in-shell international trade across Europe and the Middle East.",
              "skinColorDescription": "Stout light brown shell with light amber kernel"
            }
          },
          "harvestWindows": [
            {
              "country": "Chile",
              "countryCode": "CL",
              "hemisphere": 1,
              "startWeek": 10,
              "endWeek": 15,
              "regionName": "Valle de Aconcagua y Coquimbo"
            },
            {
              "country": "Estados Unidos",
              "countryCode": "US",
              "hemisphere": 2,
              "startWeek": 36,
              "endWeek": 41,
              "regionName": "California Central Valley"
            },
            {
              "country": "México",
              "countryCode": "MX",
              "hemisphere": 2,
              "startWeek": 36,
              "endWeek": 44,
              "regionName": "Sonora y Durango"
            }
          ]
        }
      ]
    }
  ]
}''';
