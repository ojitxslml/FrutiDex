import { Species, Variety } from '../types';

export const fallbackSpecies: Species[] = [
  { id: 1, commonName: 'Cereza', name: 'Cereza', nameEn: 'Sweet Cherry', scientificName: 'Prunus avium', iconName: 'cherry', season: 'Verano', varietiesCount: 5 },
  { id: 2, commonName: 'Manzana', name: 'Manzana', nameEn: 'Apple', scientificName: 'Malus domestica', iconName: 'apple', season: 'Otoño', varietiesCount: 4, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_46b461ac_frutidex-apple-apple.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_46b461ac_frutidex-apple-apple.jpg' },
  { id: 3, commonName: 'Uva de Mesa', name: 'Uva de Mesa', nameEn: 'Table Grape', scientificName: 'Vitis vinifera', iconName: 'grape', season: 'Verano / Otoño', varietiesCount: 5, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023356_2e71a9da_frutidex-grape-grape.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023356_2e71a9da_frutidex-grape-grape.jpg' },
  { id: 4, commonName: 'Arándano', name: 'Arándano', nameEn: 'Blueberry', scientificName: 'Vaccinium corymbosum', iconName: 'blueberry', season: 'Primavera / Verano', varietiesCount: 4, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_93380e25_frutidex-blueberry-blueberry.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_93380e25_frutidex-blueberry-blueberry.jpg' },
  { id: 5, commonName: 'Palta / Aguacate', name: 'Palta / Aguacate', nameEn: 'Avocado', scientificName: 'Persea americana', iconName: 'avocado', season: 'Todo el año', varietiesCount: 3, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_03f0b379_frutidex-avocado-avocado.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_03f0b379_frutidex-avocado-avocado.jpg' },
  { id: 6, commonName: 'Durazno / Melocotón', name: 'Durazno / Melocotón', nameEn: 'Peach', scientificName: 'Prunus persica', iconName: 'peach', season: 'Verano', varietiesCount: 3, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_a5455782_frutidex-peach-peach.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_a5455782_frutidex-peach-peach.jpg' },
  { id: 7, commonName: 'Pera', name: 'Pera', nameEn: 'European Pear', scientificName: 'Pyrus communis', iconName: 'pear', season: 'Otoño', varietiesCount: 3, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_958be9fb_frutidex-pear-pear.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_958be9fb_frutidex-pear-pear.jpg' },
  { id: 8, commonName: 'Ciruela', name: 'Ciruela', nameEn: 'Japanese Plum', scientificName: 'Prunus salicina', iconName: 'plum', season: 'Verano', varietiesCount: 3, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_341e4bfb_frutidex-plum-plum.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_341e4bfb_frutidex-plum-plum.jpg' },
  { id: 9, commonName: 'Damasco / Albaricoque', name: 'Damasco / Albaricoque', nameEn: 'Apricot', scientificName: 'Prunus armeniaca', iconName: 'apricot', season: 'Primavera', varietiesCount: 2, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_ecd209fc_frutidex-apricot-apricot.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_ecd209fc_frutidex-apricot-apricot.jpg' },
  { id: 10, commonName: 'Naranja', name: 'Naranja', nameEn: 'Sweet Orange', scientificName: 'Citrus sinensis', iconName: 'orange', season: 'Invierno', varietiesCount: 2, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_e75c5dfd_frutidex-orange-orange.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_e75c5dfd_frutidex-orange-orange.jpg' },
  { id: 11, commonName: 'Limón', name: 'Limón', nameEn: 'Lemon', scientificName: 'Citrus limon', iconName: 'lemon', season: 'Invierno / Primavera', varietiesCount: 2, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_e88a9e0d_frutidex-lemon-lemon.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_e88a9e0d_frutidex-lemon-lemon.jpg' },
  { id: 12, commonName: 'Mandarina / Clementina', name: 'Mandarina / Clementina', nameEn: 'Mandarin', scientificName: 'Citrus reticulata', iconName: 'mandarin', season: 'Otoño / Invierno', varietiesCount: 3, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023356_c6c355e7_frutidex-mandarin-mandarin.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023356_c6c355e7_frutidex-mandarin-mandarin.jpg' },
  { id: 13, commonName: 'Mango', name: 'Mango', nameEn: 'Mango', scientificName: 'Mangifera indica', iconName: 'mango', season: 'Verano', varietiesCount: 2, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_b01e455e_frutidex-mango-mango.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_b01e455e_frutidex-mango-mango.jpg' },
  { id: 14, commonName: 'Frutilla / Fresa', name: 'Frutilla / Fresa', nameEn: 'Strawberry', scientificName: 'Fragaria ananassa', iconName: 'strawberry', season: 'Primavera / Verano', varietiesCount: 2, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_2b8a76fc_frutidex-strawberry-strawberry.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023036_2b8a76fc_frutidex-strawberry-strawberry.jpg' },
  { id: 15, commonName: 'Plátano / Banana', name: 'Plátano / Banana', nameEn: 'Banana', scientificName: 'Musa acuminata', iconName: 'banana', season: 'Todo el año', varietiesCount: 2, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_bfdc6d6a_frutidex-banana-banana.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_bfdc6d6a_frutidex-banana-banana.jpg' },
  { id: 16, commonName: 'Piña / Ananá', name: 'Piña / Ananá', nameEn: 'Pineapple', scientificName: 'Ananas comosus', iconName: 'pineapple', season: 'Todo el año', varietiesCount: 2, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_0f0d2706_frutidex-pineapple-pineapple.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_0f0d2706_frutidex-pineapple-pineapple.jpg' },
  { id: 17, commonName: 'Higo', name: 'Higo', nameEn: 'Common Fig', scientificName: 'Ficus carica', iconName: 'fig', season: 'Verano / Otoño', varietiesCount: 2, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023356_e12a4278_frutidex-fig-fig.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023356_e12a4278_frutidex-fig-fig.jpg' },
  { id: 18, commonName: 'Olivo / Aceituna', name: 'Olivo / Aceituna', nameEn: 'Olive', scientificName: 'Olea europaea', iconName: 'olive', season: 'Otoño', varietiesCount: 2, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023356_993a8e5b_frutidex-olive-olive.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023356_993a8e5b_frutidex-olive-olive.jpg' },
  { id: 19, commonName: 'Almendra', name: 'Almendra', nameEn: 'Almond', scientificName: 'Prunus dulcis', iconName: 'almond', season: 'Fin Verano', varietiesCount: 2, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_ff133f28_frutidex-almond-almond.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_ff133f28_frutidex-almond-almond.jpg' },
  { id: 20, commonName: 'Pomelo / Toronja', name: 'Pomelo / Toronja', nameEn: 'Grapefruit', scientificName: 'Citrus paradisi', iconName: 'grapefruit', season: 'Invierno', varietiesCount: 2, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_5fe5c363_frutidex-grapefruit-grapefruit.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_5fe5c363_frutidex-grapefruit-grapefruit.jpg' },
  { id: 21, commonName: 'Kiwi', name: 'Kiwi', nameEn: 'Kiwifruit', scientificName: 'Actinidia deliciosa', iconName: 'kiwi', season: 'Otoño', varietiesCount: 3, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_7b0ec2c5_frutidex-kiwi-kiwi.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_7b0ec2c5_frutidex-kiwi-kiwi.jpg' },
  { id: 22, commonName: 'Frambuesa', name: 'Frambuesa', nameEn: 'Red Raspberry', scientificName: 'Rubus idaeus', iconName: 'raspberry', season: 'Verano', varietiesCount: 3, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_36414786_frutidex-raspberry-raspberry.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_36414786_frutidex-raspberry-raspberry.jpg' },
  { id: 23, commonName: 'Granada', name: 'Granada', nameEn: 'Pomegranate', scientificName: 'Punica granatum', iconName: 'pomegranate', season: 'Otoño', varietiesCount: 3, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_0191db52_frutidex-pomegranate-pomegranate.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023037_0191db52_frutidex-pomegranate-pomegranate.jpg' },
  { id: 24, commonName: 'Nuez de Nogal', name: 'Nuez de Nogal', nameEn: 'Walnut', scientificName: 'Juglans regia', iconName: 'walnut', season: 'Otoño', varietiesCount: 2, imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023356_b2e2d84b_frutidex-walnut-walnut.jpg', photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119023356_b2e2d84b_frutidex-walnut-walnut.jpg' },
];

export const FALLBACK_SPECIES = fallbackSpecies;

export const fallbackVarieties: Variety[] = [
  {
    id: 1,
    speciesId: 1,
    speciesCommonName: 'Cereza',
    name: 'Santina',
    breederOrigin: 'Canadá (Summerland)',
    description: 'Variedad temprana muy codiciada para envíos aéreos a China. Pulpa firme y sabor suave.',
    skinColorDescription: 'Rojo caoba brillante',
    brixMin: 17.0,
    brixMax: 21.0,
    brixDegrees: 18.5,
    acidityLevel: 7.2,
    caliberStandard: '28-30mm',
    caliber: '28-30mm (Jumbo)',
    hexColorSample: '#5C061C',
    colorHex: '#5C061C',
    harvestWindows: [
      { country: 'Chile', countryCode: 'CL', hemisphere: 1, startWeek: 45, endWeek: 49, peakWeek: 47, regionName: "Valle Central (O'Higgins y Maule)" },
      { country: 'España', countryCode: 'ES', hemisphere: 2, startWeek: 20, endWeek: 22, peakWeek: 21, regionName: 'Valle del Jerte (Extremadura)' },
      { country: 'Argentina', countryCode: 'AR', hemisphere: 1, startWeek: 48, endWeek: 50, peakWeek: 49, regionName: 'Mendoza y Valle de Uco' }
    ]
  },
  {
    id: 2,
    speciesId: 1,
    speciesCommonName: 'Cereza',
    name: 'Lapins',
    breederOrigin: 'Canadá (Summerland)',
    description: 'Variedad autofértil de enorme productividad. Fruto grande, firme y resistente a la lluvia.',
    skinColorDescription: 'Rojo oscuro purpúreo',
    brixMin: 18.0,
    brixMax: 22.0,
    brixDegrees: 19.5,
    acidityLevel: 8.0,
    caliberStandard: '28-32mm',
    caliber: '28-32mm',
    hexColorSample: '#4A0413',
    colorHex: '#4A0413',
    harvestWindows: [
      { country: 'Chile', countryCode: 'CL', hemisphere: 1, startWeek: 50, endWeek: 52, peakWeek: 51, regionName: 'Valle de Curicó y Maule' },
      { country: 'España', countryCode: 'ES', hemisphere: 2, startWeek: 23, endWeek: 25, peakWeek: 24, regionName: 'Zaragoza y Valle del Ebro' },
      { country: 'Estados Unidos', countryCode: 'US', hemisphere: 2, startWeek: 25, endWeek: 28, peakWeek: 26, regionName: 'Yakima Valley (Washington)' }
    ]
  },
  {
    id: 3,
    speciesId: 2,
    speciesCommonName: 'Manzana',
    name: 'Granny Smith',
    breederOrigin: 'Australia',
    description: 'La reina de las manzanas ácidas y verdes. Pulpa muy dura, jugosa y fresca.',
    skinColorDescription: 'Verde esmeralda brillante con lenticelas',
    brixMin: 11.0,
    brixMax: 13.5,
    brixDegrees: 12.5,
    acidityLevel: 9.5,
    caliberStandard: '70-80mm',
    caliber: '70-80mm',
    hexColorSample: '#7BB643',
    colorHex: '#7BB643',
    imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_f80e42c7_frutidex-apple-granny-smith.jpg',
    photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_f80e42c7_frutidex-apple-granny-smith.jpg',
    harvestWindows: [
      { country: 'Chile', countryCode: 'CL', hemisphere: 1, startWeek: 10, endWeek: 14, peakWeek: 12, regionName: "O'Higgins y Maule" },
      { country: 'Argentina', countryCode: 'AR', hemisphere: 1, startWeek: 9, endWeek: 13, peakWeek: 11, regionName: 'Alto Valle de Río Negro' },
      { country: 'Estados Unidos', countryCode: 'US', hemisphere: 2, startWeek: 41, endWeek: 45, peakWeek: 43, regionName: 'Washington State' }
    ]
  },
  {
    id: 4,
    speciesId: 3,
    speciesCommonName: 'Uva de Mesa',
    name: 'Sweet Globe',
    breederOrigin: 'EE.UU. (IFG)',
    description: 'Uva blanca sin semilla de calibre jumbo. Textura extremadamente crocante.',
    skinColorDescription: 'Verde claro brillante',
    brixMin: 18.0,
    brixMax: 22.0,
    brixDegrees: 20.0,
    acidityLevel: 4.5,
    caliberStandard: '22-26mm',
    caliber: '22-26mm',
    hexColorSample: '#8EB021',
    colorHex: '#8EB021',
    imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_c1d5d6ed_frutidex-grape-sweet-globe.jpg',
    photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_c1d5d6ed_frutidex-grape-sweet-globe.jpg',
    harvestWindows: [
      { country: 'Perú', countryCode: 'PE', hemisphere: 1, startWeek: 44, endWeek: 5, peakWeek: 49, regionName: 'Piura e Ica' },
      { country: 'Chile', countryCode: 'CL', hemisphere: 1, startWeek: 3, endWeek: 10, peakWeek: 6, regionName: 'Valle de Copiapó y Aconcagua' },
      { country: 'España', countryCode: 'ES', hemisphere: 2, startWeek: 33, endWeek: 39, peakWeek: 36, regionName: 'Murcia' }
    ]
  },
  {
    id: 5,
    speciesId: 5,
    speciesCommonName: 'Palta / Aguacate',
    name: 'Hass',
    breederOrigin: 'EE.UU. (California)',
    description: 'El estándar mundial de consumo. Piel rugosa que cambia a púrpura negruzco.',
    skinColorDescription: 'Piel rugosa verde a negra violácea',
    brixMin: 22.0,
    brixMax: 28.0,
    brixDegrees: 24.0,
    acidityLevel: 0.5,
    caliberStandard: 'Calibre 12-24',
    caliber: 'Calibre 12-24',
    hexColorSample: '#3E4F24',
    colorHex: '#3E4F24',
    imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_d2cc1c42_frutidex-avocado-hass.jpg',
    photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_d2cc1c42_frutidex-avocado-hass.jpg',
    harvestWindows: [
      { country: 'México', countryCode: 'MX', hemisphere: 2, startWeek: 36, endWeek: 20, peakWeek: 46, regionName: 'Michoacán y Jalisco' },
      { country: 'Chile', countryCode: 'CL', hemisphere: 1, startWeek: 32, endWeek: 50, peakWeek: 42, regionName: 'Valle de Petorca y Quillota' },
      { country: 'Perú', countryCode: 'PE', hemisphere: 1, startWeek: 14, endWeek: 34, peakWeek: 22, regionName: 'La Libertad y Lima' }
    ]
  },
  {
    id: 6,
    speciesId: 21,
    speciesCommonName: 'Kiwi',
    name: 'Hayward',
    breederOrigin: 'Nueva Zelanda',
    description: 'El kiwi verde clásico de pulpa brillante y sabor agridulce perfecto con extraordinaria vida de poscosecha.',
    skinColorDescription: 'Piel marrón vellosa',
    brixMin: 13.0,
    brixMax: 16.5,
    brixDegrees: 14.8,
    acidityLevel: 12.0,
    caliberStandard: 'Calibre 27-36',
    caliber: 'Calibre 27-36',
    hexColorSample: '#879b29',
    colorHex: '#879b29',
    imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_936f7248_frutidex-kiwi-hayward.jpg',
    photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023037_936f7248_frutidex-kiwi-hayward.jpg',
    harvestWindows: [
      { country: 'Chile', countryCode: 'CL', hemisphere: 1, startWeek: 12, endWeek: 18, peakWeek: 15, regionName: 'Valle del Maule y Curicó' },
      { country: 'Italia', countryCode: 'IT', hemisphere: 2, startWeek: 42, endWeek: 48, peakWeek: 45, regionName: 'Latina y Emilia-Romagna' },
      { country: 'Nueva Zelanda', countryCode: 'NZ', hemisphere: 1, startWeek: 14, endWeek: 22, peakWeek: 18, regionName: 'Bay of Plenty' }
    ]
  },
  {
    id: 7,
    speciesId: 21,
    speciesCommonName: 'Kiwi',
    name: 'SunGold (Zesy002)',
    breederOrigin: 'Nueva Zelanda (Zespri)',
    description: 'Kiwi amarillo dorado premium, dulce tropical, piel suave sin vellosidades y alto en vitamina C.',
    skinColorDescription: 'Piel lisa bronceada',
    brixMin: 16.0,
    brixMax: 20.0,
    brixDegrees: 18.0,
    acidityLevel: 8.5,
    caliberStandard: 'Calibre 22-30',
    caliber: 'Calibre 22-30',
    hexColorSample: '#d4af37',
    colorHex: '#d4af37',
    imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023356_f80b8b5c_frutidex-kiwi-sungold-zespri-g3.jpg',
    photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023356_f80b8b5c_frutidex-kiwi-sungold-zespri-g3.jpg',
    harvestWindows: [
      { country: 'Nueva Zelanda', countryCode: 'NZ', hemisphere: 1, startWeek: 10, endWeek: 16, peakWeek: 13, regionName: 'Te Puke' },
      { country: 'Italia', countryCode: 'IT', hemisphere: 2, startWeek: 39, endWeek: 44, peakWeek: 41, regionName: 'Calabria y Verona' }
    ]
  },
  {
    id: 8,
    speciesId: 4,
    speciesCommonName: 'Arándano',
    name: 'Duke',
    breederOrigin: 'EE.UU. (USDA)',
    description: 'El arándano temprano estándar. Calibre mediano-grande, floración tardía que escapa de heladas y sabor crujiente.',
    skinColorDescription: 'Azul ceroso brillante',
    brixMin: 12.0,
    brixMax: 15.0,
    brixDegrees: 13.5,
    acidityLevel: 8.0,
    caliberStandard: '16-18mm',
    caliber: '16-18mm',
    hexColorSample: '#2A3458',
    colorHex: '#2A3458',
    imageUrl: 'https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_107f3774_frutidex-blueberry-ventura.jpg',
    photoUrl: 'https://frutidexstorage.blob.core.windows.net/fd-varieties/20261119023036_107f3774_frutidex-blueberry-ventura.jpg',
    harvestWindows: [
      { country: 'Perú', countryCode: 'PE', hemisphere: 1, startWeek: 30, endWeek: 48, peakWeek: 38, regionName: 'La Libertad y Lambayeque' },
      { country: 'Chile', countryCode: 'CL', hemisphere: 1, startWeek: 46, endWeek: 52, peakWeek: 49, regionName: 'Ñuble y Biobío' },
      { country: 'España', countryCode: 'ES', hemisphere: 2, startWeek: 14, endWeek: 20, peakWeek: 17, regionName: 'Huelva' }
    ]
  }
];

export const FALLBACK_VARIETIES = fallbackVarieties;
