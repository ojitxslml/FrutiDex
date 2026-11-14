const String globalCatalogJsonRaw = r'''{
  "catalogVersion": "2.0.0",
  "totalSpecies": 20,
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
      "faoCropId": "0085",
      "translations": {
        "es": { "commonName": "Cereza", "description": "Fruto carnoso de carozo, rojo a caoba, alta demanda de exportación." },
        "en": { "commonName": "Sweet Cherry", "description": "Fleshy stone fruit, deep red to dark mahogany, premium export crop." }
      },
      "varieties": [
        {
          "name": "Santina",
          "breederOrigin": "Canadá (Summerland)",
          "brixMin": 17.0, "brixMax": 21.0, "acidityLevel": 7.2, "caliberStandard": "28-30mm",
          "hexColorSample": "#5C061C",
          "imageUrl": "https://images.unsplash.com/photo-1528825871115-3581a5387919?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Variedad temprana muy codiciada para los envíos aéreos iniciales. Pulpa firme y sabor suave.", "skinColorDescription": "Rojo caoba brillante" },
            "en": { "description": "Early variety highly coveted for opening air-freight markets. Firm flesh and mild flavor.", "skinColorDescription": "Bright mahogany red" }
          },
          "harvestWindows": [
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 47, "endWeek": 49, "regionName": "Valle Central (O'Higgins y Maule)" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 20, "endWeek": 22, "regionName": "Valle del Jerte (Extremadura)" },
            { "country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 48, "endWeek": 50, "regionName": "Mendoza y Valle de Uco" }
          ]
        },
        {
          "name": "Lapins",
          "breederOrigin": "Canadá (Summerland)",
          "brixMin": 18.0, "brixMax": 22.0, "acidityLevel": 8.0, "caliberStandard": "28-32mm",
          "hexColorSample": "#4A0413",
          "imageUrl": "https://images.unsplash.com/photo-1559181567-c3190ca9959b?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Variedad autofértil de enorme productividad. Fruto grande, firme y resistente a lluvia.", "skinColorDescription": "Rojo oscuro purpúreo" },
            "en": { "description": "Self-fertile variety with high yields. Large, firm fruit with high rain crack resistance.", "skinColorDescription": "Dark purple red" }
          },
          "harvestWindows": [
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 50, "endWeek": 52, "regionName": "Valle de Curicó y Maule" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 23, "endWeek": 25, "regionName": "Zaragoza y Valle del Ebro" },
            { "country": "Estados Unidos", "countryCode": "US", "hemisphere": 2, "startWeek": 25, "endWeek": 28, "regionName": "Yakima Valley (Washington)" },
            { "country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 51, "endWeek": 1, "regionName": "Valle de Uco y Neuquén" }
          ]
        },
        {
          "name": "Regina",
          "breederOrigin": "Alemania (Jork)",
          "brixMin": 19.0, "brixMax": 23.0, "acidityLevel": 8.5, "caliberStandard": "28-32mm",
          "hexColorSample": "#3F0310",
          "imageUrl": "https://images.unsplash.com/photo-1528825871115-3581a5387919?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Variedad tardía de excelente poscosecha para largos viajes marítimos. Pedúnculo largo y firme.", "skinColorDescription": "Rojo caoba muy oscuro" },
            "en": { "description": "Late-season variety outstanding for prolonged ocean shipping. Long, firm stem.", "skinColorDescription": "Very dark mahogany" }
          },
          "harvestWindows": [
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 52, "endWeek": 2, "regionName": "Región de Los Lagos (Osorno)" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 25, "endWeek": 28, "regionName": "Lleida y El Bierzo" },
            { "country": "Estados Unidos", "countryCode": "US", "hemisphere": 2, "startWeek": 27, "endWeek": 30, "regionName": "Wenatchee y Yakima (WA)" }
          ]
        }
      ]
    },
    {
      "id": 2,
      "scientificName": "Malus domestica",
      "iconName": "apple",
      "faoCropId": "0012",
      "translations": {
        "es": { "commonName": "Manzana", "description": "Fruta pomácea de gran versatilidad agronómica y prolongada guarda en frío." },
        "en": { "commonName": "Apple", "description": "Pome fruit known for versatile cultivation and extended cold storage capability." }
      },
      "varieties": [
        {
          "name": "Royal Gala",
          "breederOrigin": "Nueva Zelanda",
          "brixMin": 12.0, "brixMax": 15.0, "acidityLevel": 4.5, "caliberStandard": "75-80mm",
          "hexColorSample": "#DE3831",
          "imageUrl": "https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Manzana bicolor dulce y aromática. Pulpa densa, jugosa y crujiente.", "skinColorDescription": "Estrías rojas sobre fondo amarillo" },
            "en": { "description": "Sweet, aromatic bi-colored apple. Dense, highly juicy and crisp texture.", "skinColorDescription": "Red stripes over yellow background" }
          },
          "harvestWindows": [
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 6, "endWeek": 9, "regionName": "Valle del Maule" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 32, "endWeek": 35, "regionName": "Girona (Cataluña)" },
            { "country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 4, "endWeek": 8, "regionName": "Alto Valle de Río Negro" },
            { "country": "Estados Unidos", "countryCode": "US", "hemisphere": 2, "startWeek": 33, "endWeek": 37, "regionName": "Wenatchee y Yakima (WA)" }
          ]
        },
        {
          "name": "Cripps Pink (Pink Lady)",
          "breederOrigin": "Australia",
          "brixMin": 13.5, "brixMax": 16.0, "acidityLevel": 6.0, "caliberStandard": "70-80mm",
          "hexColorSample": "#E86D82",
          "imageUrl": "https://images.unsplash.com/photo-1619546813926-a78fa6372cd2?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Distinguida por su rubor rosado sobre piel verde-amarilla. Gran balance azúcar-acidez.", "skinColorDescription": "Rosa intenso ruborizado" },
            "en": { "description": "Known for distinct pink blush over green-yellow skin. Great sugar-acid balance.", "skinColorDescription": "Deep pink blush" }
          },
          "harvestWindows": [
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 15, "endWeek": 18, "regionName": "Región de O'Higgins" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 43, "endWeek": 46, "regionName": "Lleida (Cataluña)" },
            { "country": "Estados Unidos", "countryCode": "US", "hemisphere": 2, "startWeek": 42, "endWeek": 46, "regionName": "Columbia Basin (Washington)" }
          ]
        }
      ]
    },
    {
      "id": 3,
      "scientificName": "Vitis vinifera",
      "iconName": "grape",
      "faoCropId": "0151",
      "translations": {
        "es": { "commonName": "Uva de Mesa", "description": "Racimos carnosos, alta selección por crocancia y apirenia (sin semillas)." },
        "en": { "commonName": "Table Grape", "description": "Clustered berries bred specifically for crunchiness and seedlessness." }
      },
      "varieties": [
        {
          "name": "Crimson Seedless",
          "breederOrigin": "EE.UU. (USDA)",
          "brixMin": 18.0, "brixMax": 21.0, "acidityLevel": 5.0, "caliberStandard": "18-22mm",
          "hexColorSample": "#A32842",
          "imageUrl": "https://images.unsplash.com/photo-1537640538966-79f369143f8f?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Uva roja apirena tardía. Bayas elípticas de pulpa crujiente y excelente tenacidad.", "skinColorDescription": "Rojo carmesí brillante" },
            "en": { "description": "Late season seedless red grape. Elongated berries with crunchy flesh.", "skinColorDescription": "Bright crimson red" }
          },
          "harvestWindows": [
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 8, "endWeek": 13, "regionName": "Valle de Aconcagua" },
            { "country": "Perú", "countryCode": "PE", "hemisphere": 1, "startWeek": 44, "endWeek": 50, "regionName": "Valle de Ica" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 35, "endWeek": 41, "regionName": "Región de Murcia" },
            { "country": "Estados Unidos", "countryCode": "US", "hemisphere": 2, "startWeek": 34, "endWeek": 42, "regionName": "San Joaquin Valley (CA)" }
          ]
        },
        {
          "name": "Sweet Globe",
          "breederOrigin": "EE.UU. (IFG)",
          "brixMin": 18.0, "brixMax": 22.0, "acidityLevel": 4.5, "caliberStandard": "22-26mm",
          "hexColorSample": "#8EB021",
          "imageUrl": "https://images.unsplash.com/photo-1596363505729-4190a9506133?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Uva blanca apirena de calibre jumbo. Textura sumamente crujiente y sabor refrescante.", "skinColorDescription": "Verde claro brillante" },
            "en": { "description": "Jumbo seedless green grape. Exceptionally crunchy texture and refreshing flavor.", "skinColorDescription": "Bright light green" }
          },
          "harvestWindows": [
            { "country": "Perú", "countryCode": "PE", "hemisphere": 1, "startWeek": 40, "endWeek": 48, "regionName": "Piura e Ica" },
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 5, "endWeek": 10, "regionName": "Copiapó y San Felipe" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 32, "endWeek": 38, "regionName": "Alicante y Murcia" }
          ]
        }
      ]
    },
    {
      "id": 4,
      "scientificName": "Vaccinium corymbosum",
      "iconName": "blueberry",
      "faoCropId": "0095",
      "translations": {
        "es": { "commonName": "Arándano", "description": "Baya azul oscura de alto contenido antioxidante, alta demanda global." },
        "en": { "commonName": "Blueberry", "description": "Dark blue antioxidant-rich superfruit with sustained global market demand." }
      },
      "varieties": [
        {
          "name": "Duke",
          "breederOrigin": "EE.UU. (USDA)",
          "brixMin": 12.0, "brixMax": 14.5, "acidityLevel": 6.5, "caliberStandard": "16-20mm",
          "hexColorSample": "#2B3A67",
          "imageUrl": "https://images.unsplash.com/photo-1498557850523-fd3d118b962e?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Variedad estándar temprana. Frutos de calibre uniforme, pruina clara y cicatriz seca.", "skinColorDescription": "Azul claro con pruina" },
            "en": { "description": "Standard early highbush blueberry. Uniform berry size with light blue bloom.", "skinColorDescription": "Light blue with heavy wax bloom" }
          },
          "harvestWindows": [
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 46, "endWeek": 49, "regionName": "Centro-Sur (Ñuble y Biobío)" },
            { "country": "Perú", "countryCode": "PE", "hemisphere": 1, "startWeek": 32, "endWeek": 40, "regionName": "La Libertad (Trujillo y Chao)" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 18, "endWeek": 23, "regionName": "Huelva (Andalucía)" },
            { "country": "Estados Unidos", "countryCode": "US", "hemisphere": 2, "startWeek": 26, "endWeek": 30, "regionName": "Willamette Valley (Oregon)" }
          ]
        }
      ]
    },
    {
      "id": 5,
      "scientificName": "Persea americana",
      "iconName": "avocado",
      "faoCropId": "0020",
      "translations": {
        "es": { "commonName": "Palta / Aguacate", "description": "Fruto oleaginoso subtropical con pulpa cremosa y grasas saludables." },
        "en": { "commonName": "Avocado", "description": "Subtropical oil-rich fruit with creamy texture and healthy monounsaturated fats." }
      },
      "varieties": [
        {
          "name": "Hass",
          "breederOrigin": "EE.UU. (California)",
          "brixMin": 22.0, "brixMax": 28.0, "acidityLevel": 1.2, "caliberStandard": "Calibre 12-24 (170-260g)",
          "hexColorSample": "#384E29",
          "imageUrl": "https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "La variedad reina del comercio mundial. Piel rugosa que vira a negro al madurar.", "skinColorDescription": "Verde oscuro rugoso a violáceo negro" },
            "en": { "description": "The dominant commercial avocado worldwide. Pebbly skin that turns purple-black.", "skinColorDescription": "Rough dark green turning to purplish black" }
          },
          "harvestWindows": [
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 32, "endWeek": 48, "regionName": "Valle de Petorca y Quillota" },
            { "country": "Perú", "countryCode": "PE", "hemisphere": 1, "startWeek": 16, "endWeek": 34, "regionName": "La Libertad, Ica y Lima" },
            { "country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 36, "endWeek": 20, "regionName": "Michoacán y Jalisco" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 48, "endWeek": 16, "regionName": "La Axarquía (Málaga y Granada)" },
            { "country": "Estados Unidos", "countryCode": "US", "hemisphere": 2, "startWeek": 14, "endWeek": 36, "regionName": "San Diego y Ventura (CA)" }
          ]
        }
      ]
    },
    {
      "id": 6,
      "scientificName": "Prunus persica",
      "iconName": "peach",
      "faoCropId": "0261",
      "translations": {
        "es": { "commonName": "Durazno / Melocotón", "description": "Fruto de carozo aterciopelado, pulpa amarilla o blanca, dulce y jugosa." },
        "en": { "commonName": "Peach", "description": "Velvety stone fruit with sweet, aromatic yellow or white flesh." }
      },
      "varieties": [
        {
          "name": "Rich Lady",
          "breederOrigin": "EE.UU. (Zaiger Genetics)",
          "brixMin": 12.0, "brixMax": 15.0, "acidityLevel": 6.0, "caliberStandard": "Calibre A/AA (70-75mm)",
          "hexColorSample": "#E57373",
          "imageUrl": "https://images.unsplash.com/photo-1595152772835-219674b2a8a6?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Durazno temprano de pulpa amarilla, firmeza sobresaliente y coloración roja intensa.", "skinColorDescription": "Rojo intenso luminoso" },
            "en": { "description": "Early yellow-fleshed peach with superior firmness and bright red blush.", "skinColorDescription": "Bright solid red" }
          },
          "harvestWindows": [
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 48, "endWeek": 51, "regionName": "Valle de Aconcagua y O'Higgins" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 24, "endWeek": 27, "regionName": "Murcia y Valle del Ebro" },
            { "country": "Estados Unidos", "countryCode": "US", "hemisphere": 2, "startWeek": 24, "endWeek": 28, "regionName": "Fresno y Central Valley (CA)" }
          ]
        }
      ]
    },
    {
      "id": 7,
      "scientificName": "Pyrus communis",
      "iconName": "pear",
      "faoCropId": "0264",
      "translations": {
        "es": { "commonName": "Pera", "description": "Fruta pomácea piriforme de textura suave, jugosa y aromática." },
        "en": { "commonName": "Pear", "description": "Pyriform pome fruit with tender, juicy and sweetly aromatic texture." }
      },
      "varieties": [
        {
          "name": "Packham's Triumph",
          "breederOrigin": "Australia",
          "brixMin": 12.5, "brixMax": 15.5, "acidityLevel": 3.8, "caliberStandard": "70-80mm",
          "hexColorSample": "#7CB342",
          "imageUrl": "https://images.unsplash.com/photo-1615484477778-ca3b77940c25?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Pera verde irregular muy jugosa y perfumada. Excelente capacidad de guarda frigorífica.", "skinColorDescription": "Verde claro a amarillento" },
            "en": { "description": "Highly juicy green pear with outstanding cold storage capacity.", "skinColorDescription": "Light green turning yellow" }
          },
          "harvestWindows": [
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 5, "endWeek": 9, "regionName": "Región de O'Higgins y Maule" },
            { "country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 3, "endWeek": 7, "regionName": "Alto Valle de Río Negro" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 34, "endWeek": 38, "regionName": "Lleida y Aragón" }
          ]
        }
      ]
    },
    {
      "id": 8,
      "scientificName": "Prunus domestica",
      "iconName": "plum",
      "faoCropId": "0278",
      "translations": {
        "es": { "commonName": "Ciruela", "description": "Fruto de carozo esférico o elíptico, pulpa carnosa dulce con matiz ácido." },
        "en": { "commonName": "Plum", "description": "Stone fruit with sweet flesh, rich skin tones, and versatile shelf-life." }
      },
      "varieties": [
        {
          "name": "Angeleno",
          "breederOrigin": "EE.UU. (California)",
          "brixMin": 16.0, "brixMax": 20.0, "acidityLevel": 6.5, "caliberStandard": "50-55mm",
          "hexColorSample": "#4A154B",
          "imageUrl": "https://images.unsplash.com/photo-1568702846914-96b305d2aaeb?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Ciruela japonesa tardía de piel oscura y pulpa amarilla. La principal ciruela de exportación marítima.", "skinColorDescription": "Rojo violáceo casi negro" },
            "en": { "description": "Late Japanese plum with dark skin and yellow flesh. Premier ocean shipping plum.", "skinColorDescription": "Dark purple-black" }
          },
          "harvestWindows": [
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 6, "endWeek": 11, "regionName": "Valle Central (O'Higgins y Maule)" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 35, "endWeek": 40, "regionName": "Extremadura (Vegas Altas)" },
            { "country": "Estados Unidos", "countryCode": "US", "hemisphere": 2, "startWeek": 34, "endWeek": 39, "regionName": "San Joaquin Valley (CA)" }
          ]
        }
      ]
    },
    {
      "id": 9,
      "scientificName": "Prunus armeniaca",
      "iconName": "apricot",
      "faoCropId": "0013",
      "translations": {
        "es": { "commonName": "Damasco / Albaricoque", "description": "Fruto de carozo aterciopelado anaranjado, aroma intenso y sabor equilibrado." },
        "en": { "commonName": "Apricot", "description": "Golden-orange stone fruit with velvety skin and rich sweet-tart aroma." }
      },
      "varieties": [
        {
          "name": "Castlebrite",
          "breederOrigin": "EE.UU. (California)",
          "brixMin": 12.0, "brixMax": 15.0, "acidityLevel": 7.0, "caliberStandard": "45-50mm",
          "hexColorSample": "#FB8C00",
          "imageUrl": "https://images.unsplash.com/photo-1501746877-14782df58970?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Variedad precoz con atractivo rubor rojo. Pulpa firme y buena resistencia al transporte.", "skinColorDescription": "Naranja brillante con rubor rojo" },
            "en": { "description": "Early season apricot with bright orange-red blush and firm shipping texture.", "skinColorDescription": "Bright orange with red blush" }
          },
          "harvestWindows": [
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 19, "endWeek": 23, "regionName": "Murcia y Valencia" },
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 46, "endWeek": 49, "regionName": "Valle de Curicó" },
            { "country": "Turquía", "countryCode": "TR", "hemisphere": 2, "startWeek": 24, "endWeek": 28, "regionName": "Malatya" }
          ]
        }
      ]
    },
    {
      "id": 10,
      "scientificName": "Citrus sinensis",
      "iconName": "orange",
      "faoCropId": "0249",
      "translations": {
        "es": { "commonName": "Naranja", "description": "Cítrico dulce de alto contenido de vitamina C, gran producción mundial de jugo y fresco." },
        "en": { "commonName": "Sweet Orange", "description": "Classic sweet citrus rich in vitamin C, leading global fresh and juice market." }
      },
      "varieties": [
        {
          "name": "Valencia Late",
          "breederOrigin": "España / Azores",
          "brixMin": 11.0, "brixMax": 14.0, "acidityLevel": 8.0, "caliberStandard": "Calibre 64-88 (70-85mm)",
          "hexColorSample": "#EF6C00",
          "imageUrl": "https://images.unsplash.com/photo-1547514701-42782101795e?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "La naranja más cultivada del mundo. Inmejorable rendimiento en jugo dulce y fresco.", "skinColorDescription": "Naranja intenso liso" },
            "en": { "description": "The world's foremost juice and table orange. Outstanding juice yield and sugar-acid balance.", "skinColorDescription": "Deep orange smooth rind" }
          },
          "harvestWindows": [
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 14, "endWeek": 28, "regionName": "Valencia y Sevilla" },
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 34, "endWeek": 44, "regionName": "Valle Central (Metropolitana y O'Higgins)" },
            { "country": "Estados Unidos", "countryCode": "US", "hemisphere": 2, "startWeek": 12, "endWeek": 26, "regionName": "Florida y California" },
            { "country": "Brasil", "countryCode": "BR", "hemisphere": 1, "startWeek": 26, "endWeek": 46, "regionName": "São Paulo Citrus Belt" }
          ]
        }
      ]
    },
    {
      "id": 11,
      "scientificName": "Citrus limon",
      "iconName": "lemon",
      "faoCropId": "0198",
      "translations": {
        "es": { "commonName": "Limón", "description": "Cítrico ácido de cáscara aromática, uso culinario, agroindustrial y fresco universal." },
        "en": { "commonName": "Lemon", "description": "Acidic citrus fruit with fragrant peel, indispensable for culinary and industrial use." }
      },
      "varieties": [
        {
          "name": "Eureka",
          "breederOrigin": "EE.UU. (California)",
          "brixMin": 7.5, "brixMax": 9.5, "acidityLevel": 50.0, "caliberStandard": "Calibre 95-140 (55-68mm)",
          "hexColorSample": "#F9A825",
          "imageUrl": "https://images.unsplash.com/photo-1534447677768-be436bb09401?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Variedad de limón amarillo por excelencia. Floración casi continua, jugo abundante y piel fina.", "skinColorDescription": "Amarillo canario brillante" },
            "en": { "description": "The classic commercial lemon. High juice content, seedless or low seed, thin smooth rind.", "skinColorDescription": "Bright canary yellow" }
          },
          "harvestWindows": [
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 20, "endWeek": 38, "regionName": "Coquimbo y Valparaíso" },
            { "country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 16, "endWeek": 36, "regionName": "Tucumán" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 40, "endWeek": 18, "regionName": "Murcia y Alicante" },
            { "country": "Estados Unidos", "countryCode": "US", "hemisphere": 2, "startWeek": 42, "endWeek": 18, "regionName": "Ventura County (California)" }
          ]
        }
      ]
    },
    {
      "id": 12,
      "scientificName": "Citrus reticulata",
      "iconName": "mandarin",
      "faoCropId": "0214",
      "translations": {
        "es": { "commonName": "Mandarina / Clementina", "description": "Cítrico fácil de pelar, segmentos dulces sin pepas de altísima aceptación infantil." },
        "en": { "commonName": "Mandarin / Tangerine", "description": "Easy-peeler citrus with sweet seedless segments and global market growth." }
      },
      "varieties": [
        {
          "name": "W. Murcott (Nadorcott)",
          "breederOrigin": "Marruecos",
          "brixMin": 12.0, "brixMax": 15.5, "acidityLevel": 9.0, "caliberStandard": "Calibre 1-3 (54-68mm)",
          "hexColorSample": "#FF9800",
          "imageUrl": "https://images.unsplash.com/photo-1557800636-894a64c1696f?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "La mandarina tardía más valorada en exportación. Color naranja rojizo intenso, dulzura extrema.", "skinColorDescription": "Naranja rojizo brillante" },
            "en": { "description": "Premium late mandarin. Deep reddish-orange color, exceptional sweetness and easy peeling.", "skinColorDescription": "Intense reddish orange" }
          },
          "harvestWindows": [
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 32, "endWeek": 42, "regionName": "Coquimbo y O'Higgins" },
            { "country": "Perú", "countryCode": "PE", "hemisphere": 1, "startWeek": 24, "endWeek": 36, "regionName": "Ica y Lima" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 3, "endWeek": 15, "regionName": "Comunidad Valenciana" },
            { "country": "Marruecos", "countryCode": "MA", "hemisphere": 2, "startWeek": 2, "endWeek": 16, "regionName": "Souss-Massa y Berkane" }
          ]
        }
      ]
    },
    {
      "id": 13,
      "scientificName": "Mangifera indica",
      "iconName": "mango",
      "faoCropId": "0215",
      "translations": {
        "es": { "commonName": "Mango", "description": "Fruto tropical de pulpa dorada aromática, alto dulzor y textura sedosa." },
        "en": { "commonName": "Mango", "description": "King of tropical fruits with juicy golden flesh, rich sweetness, and silky texture." }
      },
      "varieties": [
        {
          "name": "Kent",
          "breederOrigin": "EE.UU. (Florida)",
          "brixMin": 15.0, "brixMax": 19.0, "acidityLevel": 3.0, "caliberStandard": "Calibre 6-12 (400-650g)",
          "hexColorSample": "#FFA000",
          "imageUrl": "https://images.unsplash.com/photo-1553279768-865429fa0078?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Variedad sin fibra de pulpa tierna y muy dulce. El estándar de calidad en Europa y EE.UU.", "skinColorDescription": "Verde con rubor rojo intenso" },
            "en": { "description": "Fiberless, rich sweet flavor with melt-in-the-mouth texture. Leading export variety.", "skinColorDescription": "Greenish-yellow with rich red blush" }
          },
          "harvestWindows": [
            { "country": "Perú", "countryCode": "PE", "hemisphere": 1, "startWeek": 48, "endWeek": 10, "regionName": "Piura (Valle del Chira)" },
            { "country": "México", "countryCode": "MX", "hemisphere": 2, "startWeek": 22, "endWeek": 36, "regionName": "Sinaloa y Nayarit" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 36, "endWeek": 44, "regionName": "Málaga (La Axarquía)" }
          ]
        }
      ]
    },
    {
      "id": 14,
      "scientificName": "Fragaria x ananassa",
      "iconName": "strawberry",
      "faoCropId": "0333",
      "translations": {
        "es": { "commonName": "Frutilla / Fresa", "description": "Baya roja cónica aromática, consumo en fresco y agroindustria de postres." },
        "en": { "commonName": "Strawberry", "description": "Conical red aggregate fruit loved globally for sweet aroma and fresh snacking." }
      },
      "varieties": [
        {
          "name": "San Andreas",
          "breederOrigin": "EE.UU. (UC Davis)",
          "brixMin": 9.0, "brixMax": 12.0, "acidityLevel": 7.5, "caliberStandard": "Calibre Extra (25-35g)",
          "hexColorSample": "#C2185B",
          "imageUrl": "https://images.unsplash.com/photo-1464965911861-746a04b4bca6?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Variedad refloreciente de día neutro. Frutos cónicos firmes, color rojo brillante y excelente sabor.", "skinColorDescription": "Rojo carmesí brillante" },
            "en": { "description": "Day-neutral variety producing uniformly conical fruit with high firmness and berry shine.", "skinColorDescription": "Bright glossy red" }
          },
          "harvestWindows": [
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 4, "endWeek": 22, "regionName": "Huelva (Andalucía)" },
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 40, "endWeek": 16, "regionName": "San Pedro de Melipilla" },
            { "country": "Estados Unidos", "countryCode": "US", "hemisphere": 2, "startWeek": 10, "endWeek": 44, "regionName": "Watsonville y Salinas (CA)" }
          ]
        }
      ]
    },
    {
      "id": 15,
      "scientificName": "Musa paradisiaca",
      "iconName": "banana",
      "faoCropId": "0023",
      "translations": {
        "es": { "commonName": "Plátano / Banana", "description": "Fruta tropical rica en potasio y carbohidratos, el fruto más consumido del planeta." },
        "en": { "commonName": "Banana", "description": "The world's most consumed fruit, packed with potassium, energy and creamy sweet taste." }
      },
      "varieties": [
        {
          "name": "Cavendish",
          "breederOrigin": "Reino Unido / Chatsworth",
          "brixMin": 19.0, "brixMax": 24.0, "acidityLevel": 3.5, "caliberStandard": "Calibre 39-47 (20-22cm)",
          "hexColorSample": "#FBC02D",
          "imageUrl": "https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "El cultivar estándar del comercio mundial. Resistencia a la manipulación y textura suave.", "skinColorDescription": "Amarillo oro al madurar" },
            "en": { "description": "The global benchmark export cultivar. Excellent shipping durability and smooth sweet flesh.", "skinColorDescription": "Bright golden yellow" }
          },
          "harvestWindows": [
            { "country": "Ecuador", "countryCode": "EC", "hemisphere": 1, "startWeek": 1, "endWeek": 52, "regionName": "Guayas, Los Ríos y El Oro (Todo el año)" },
            { "country": "Colombia", "countryCode": "CO", "hemisphere": 2, "startWeek": 1, "endWeek": 52, "regionName": "Urabá y Magdalena (Todo el año)" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 1, "endWeek": 52, "regionName": "Islas Canarias" }
          ]
        }
      ]
    },
    {
      "id": 16,
      "scientificName": "Ananas comosus",
      "iconName": "pineapple",
      "faoCropId": "0274",
      "translations": {
        "es": { "commonName": "Piña / Ananá", "description": "Infrutescencia tropical jugosa, dulce y refrescante, rica en bromelina." },
        "en": { "commonName": "Pineapple", "description": "Juicy tropical composite fruit with intense sweet-tart flavor and digestive enzymes." }
      },
      "varieties": [
        {
          "name": "MD-2 (Golden Sweet)",
          "breederOrigin": "Costa Rica / PRI",
          "brixMin": 14.0, "brixMax": 17.5, "acidityLevel": 5.0, "caliberStandard": "Calibre 6-10 (1.5-2.2kg)",
          "hexColorSample": "#E65100",
          "imageUrl": "https://images.unsplash.com/photo-1550258987-190a2d41a8ba?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "La piña dorada extra dulce. Pulpa amarilla translúcida y cuatro veces más vitamina C.", "skinColorDescription": "Amarillo dorado brillante" },
            "en": { "description": "Extra sweet golden pineapple. Golden pulp, uniform sweetness, and low acidity.", "skinColorDescription": "Golden orange-yellow" }
          },
          "harvestWindows": [
            { "country": "Colombia", "countryCode": "CO", "hemisphere": 2, "startWeek": 1, "endWeek": 52, "regionName": "Valle del Cauca y Santander" },
            { "country": "Ecuador", "countryCode": "EC", "hemisphere": 1, "startWeek": 1, "endWeek": 52, "regionName": "Santo Domingo" }
          ]
        }
      ]
    },
    {
      "id": 17,
      "scientificName": "Ficus carica",
      "iconName": "fig",
      "faoCropId": "0139",
      "translations": {
        "es": { "commonName": "Higo", "description": "Sicono carnoso y meloso milenario del Mediterráneo, consumo fresco y seco." },
        "en": { "commonName": "Fig", "description": "Ancient Mediterranean syconium fruit with honey-like sweet pulp and delicate crunch." }
      },
      "varieties": [
        {
          "name": "Cuello de Dama (Black Mission)",
          "breederOrigin": "Mediterráneo / España",
          "brixMin": 18.0, "brixMax": 25.0, "acidityLevel": 2.5, "caliberStandard": "35-45mm",
          "hexColorSample": "#6A1B9A",
          "imageUrl": "https://images.unsplash.com/photo-1601493700631-2b16ec4b4716?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Higo negro de pulpa roja acaramelada. Considerado el más fino y dulce del mundo.", "skinColorDescription": "Púrpura muy oscuro a negro" },
            "en": { "description": "Richly sweet black fig with strawberry-red pulp and chewy honeyed texture.", "skinColorDescription": "Deep purple to black" }
          },
          "harvestWindows": [
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 32, "endWeek": 42, "regionName": "Extremadura y Toledo" },
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 3, "endWeek": 12, "regionName": "Región Metropolitana (Tiltil)" },
            { "country": "Turquía", "countryCode": "TR", "hemisphere": 2, "startWeek": 33, "endWeek": 41, "regionName": "Aydin y Egeo" }
          ]
        }
      ]
    },
    {
      "id": 18,
      "scientificName": "Olea europaea",
      "iconName": "olive",
      "faoCropId": "0245",
      "translations": {
        "es": { "commonName": "Olivo / Aceituna", "description": "Fruto oleaginoso emblemático de la cuenca mediterránea, aceite virgen extra y mesa." },
        "en": { "commonName": "Olive", "description": "Iconic Mediterranean drupe produced for extra virgin olive oil and table consumption." }
      },
      "varieties": [
        {
          "name": "Arbequina",
          "breederOrigin": "España (Cataluña)",
          "brixMin": 16.0, "brixMax": 22.0, "acidityLevel": 0.2, "caliberStandard": "Pequeño (1-2g)",
          "hexColorSample": "#558B2F",
          "imageUrl": "https://images.unsplash.com/photo-1541256942802-7b299b483ae8?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "Variedad reina del cultivo superintensivo. Aceite muy frutado, aromático, sin amargor.", "skinColorDescription": "Verde amarillento a violáceo negro" },
            "en": { "description": "Premier high-density grove olive. Delivers mild, fruity and sweetly aromatic oil.", "skinColorDescription": "Green to dark purple at harvest" }
          },
          "harvestWindows": [
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 42, "endWeek": 51, "regionName": "Andalucía y Cataluña" },
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 17, "endWeek": 26, "regionName": "Valle del Huasco y Maule" },
            { "country": "Argentina", "countryCode": "AR", "hemisphere": 1, "startWeek": 16, "endWeek": 25, "regionName": "Catamarca y La Rioja" }
          ]
        }
      ]
    },
    {
      "id": 19,
      "scientificName": "Prunus dulcis",
      "iconName": "almond",
      "faoCropId": "0006",
      "translations": {
        "es": { "commonName": "Almendra", "description": "Fruto seco de alto valor calórico, proteínas y aceites monoinsaturados esenciales." },
        "en": { "commonName": "Almond", "description": "World-leading tree nut packed with protein, vitamin E, and heart-healthy lipids." }
      },
      "varieties": [
        {
          "name": "Nonpareil",
          "breederOrigin": "EE.UU. (California)",
          "brixMin": 4.0, "brixMax": 6.0, "acidityLevel": 1.0, "caliberStandard": "Calibre 23-25 (pepitas/onza)",
          "hexColorSample": "#8D6E63",
          "imageUrl": "https://images.unsplash.com/photo-1508061252224-23757423b363?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "La almendra más cotizada del mercado global. Cáscara blanda de fácil quebrado y pepa dulce.", "skinColorDescription": "Cáscara clara y semilla café canela" },
            "en": { "description": "The gold standard California almond. Paper-thin shell and sweet, smooth kernel.", "skinColorDescription": "Light tan shell, cinnamon kernel" }
          },
          "harvestWindows": [
            { "country": "Estados Unidos", "countryCode": "US", "hemisphere": 2, "startWeek": 32, "endWeek": 38, "regionName": "Central Valley (California)" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 34, "endWeek": 40, "regionName": "Andalucía y Aragón" },
            { "country": "Chile", "countryCode": "CL", "hemisphere": 1, "startWeek": 7, "endWeek": 12, "regionName": "Región de O'Higgins y Metropolitana" },
            { "country": "Australia", "countryCode": "AU", "hemisphere": 1, "startWeek": 6, "endWeek": 12, "regionName": "Riverina y Murray Valley" }
          ]
        }
      ]
    },
    {
      "id": 20,
      "scientificName": "Citrus paradisi",
      "iconName": "grapefruit",
      "faoCropId": "0152",
      "translations": {
        "es": { "commonName": "Pomelo / Toronja", "description": "Cítrico de gran tamaño, pulpa rubí o rosada, refrescante sabor agridulce." },
        "en": { "commonName": "Grapefruit", "description": "Large citrus fruit with pink or ruby pulp, refreshing bittersweet tangy flavor." }
      },
      "varieties": [
        {
          "name": "Star Ruby",
          "breederOrigin": "EE.UU. (Texas)",
          "brixMin": 9.5, "brixMax": 13.0, "acidityLevel": 16.0, "caliberStandard": "Calibre 32-48 (85-105mm)",
          "hexColorSample": "#F06292",
          "imageUrl": "https://images.unsplash.com/photo-1577234286642-fc512a5f8f11?auto=format&fit=crop&w=600&q=80",
          "translations": {
            "es": { "description": "El pomelo de color rojo más intenso. Prácticamente sin semillas, piel fina y jugo dulce.", "skinColorDescription": "Amarillo con rubor rosado a rojo intenso" },
            "en": { "description": "The deepest red-fleshed grapefruit. Virtually seedless with thin skin and sweet juice.", "skinColorDescription": "Yellow with deep ruby blush" }
          },
          "harvestWindows": [
            { "country": "Estados Unidos", "countryCode": "US", "hemisphere": 2, "startWeek": 40, "endWeek": 18, "regionName": "Rio Grande Valley TX y Florida" },
            { "country": "Sudáfrica", "countryCode": "ZA", "hemisphere": 1, "startWeek": 15, "endWeek": 28, "regionName": "Limpopo y Mpumalanga" },
            { "country": "España", "countryCode": "ES", "hemisphere": 2, "startWeek": 42, "endWeek": 14, "regionName": "Murcia y Valencia" }
          ]
        }
      ]
    }
  ]
}
''';
