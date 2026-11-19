import catalog from '../../../../data/global_varieties_catalog.json';
import type { Species, Variety } from '../types';

// Codex (OpenAI) helped reuse the initial catalog in the admin panel.
export const fallbackSpecies: Species[] = catalog.species.map(s => ({
  id: s.id, scientificName: s.scientificName, iconName: s.iconName, commonName: s.translations.es.commonName,
  name: s.translations.es.commonName, nameEn: s.translations.en.commonName,
  description: s.translations.es.description, translations: s.translations,
  varietiesCount: s.varieties.length, imageUrl: s.imageUrl, photoUrl: s.imageUrl,
}));

// Los números locales siguen el orden de las fichas del catálogo inicial.
export const fallbackVarieties: Variety[] = catalog.species.flatMap(s => s.varieties.map(v => ({
  ...v, speciesId: s.id, speciesCommonName: s.translations.es.commonName, description: v.translations.es.description,
  skinColorDescription: v.translations.es.skinColorDescription, colorHex: v.hexColorSample, caliber: v.caliberStandard,
  photoUrl: v.imageUrl, brixDegrees: (v.brixMin + v.brixMax) / 2,
}))).map((v, index) => ({...v, id: index + 1}));

export const countryCodes = new Map(fallbackVarieties.flatMap(v =>
  v.harvestWindows.map(w => [w.country, w.countryCode] as const)));
