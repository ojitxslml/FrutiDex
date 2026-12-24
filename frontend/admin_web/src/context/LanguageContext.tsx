import React, { createContext, useContext, useEffect, useMemo, useState } from 'react';
import { Species } from '../types';
import { fallbackSpecies } from '../data/fallbackCatalog';

export type AdminLang = 'es' | 'en';

const STORAGE_KEY = 'frutidex_lang';

interface LanguageContextValue {
  lang: AdminLang;
  isEn: boolean;
  setLang: (lang: AdminLang) => void;
  toggleLang: () => void;
  t: (es: string, en: string) => string;
}

const LanguageContext = createContext<LanguageContextValue | undefined>(undefined);

function readSavedLang(): AdminLang {
  const saved = localStorage.getItem(STORAGE_KEY);
  return saved === 'en' ? 'en' : 'es';
}

export const LanguageProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [lang, setLangState] = useState<AdminLang>(readSavedLang);

  useEffect(() => {
    document.documentElement.lang = lang;
  }, [lang]);

  const value = useMemo<LanguageContextValue>(() => {
    const setLang = (next: AdminLang) => {
      localStorage.setItem(STORAGE_KEY, next);
      setLangState(next);
    };
    return {
      lang,
      isEn: lang === 'en',
      setLang,
      toggleLang: () => setLang(lang === 'es' ? 'en' : 'es'),
      t: (es: string, en: string) => (lang === 'en' ? en : es),
    };
  }, [lang]);

  return <LanguageContext.Provider value={value}>{children}</LanguageContext.Provider>;
};

export function useLanguage(): LanguageContextValue {
  const ctx = useContext(LanguageContext);
  if (!ctx) {
    throw new Error('useLanguage must be used within a LanguageProvider');
  }
  return ctx;
}

const fallbackByIcon = new Map(
  fallbackSpecies.filter((s) => s.iconName).map((s) => [s.iconName!.toLowerCase(), s]),
);

export function speciesDisplayName(species: Species, lang: AdminLang): string {
  const esName = species.commonName || species.name || (lang === 'en' ? 'Species' : 'Especie');
  if (lang === 'es') return esName;

  const candidate = species.translations?.en?.commonName || species.nameEn;
  if (candidate && candidate.trim().toLowerCase() !== esName.trim().toLowerCase()) {
    return candidate;
  }
  const fb = species.iconName ? fallbackByIcon.get(species.iconName.toLowerCase()) : undefined;
  const fbEn = fb?.translations?.en?.commonName || fb?.nameEn;
  return fbEn || candidate || esName;
}

export function speciesDisplayDescription(species: Species, lang: AdminLang): string | undefined {
  if (lang === 'es') return species.description || species.translations?.es?.description;

  const candidate = species.translations?.en?.description;
  if (candidate && candidate.trim() !== (species.description || '').trim()) {
    return candidate;
  }
  const fb = species.iconName ? fallbackByIcon.get(species.iconName.toLowerCase()) : undefined;
  return fb?.translations?.en?.description || candidate || species.description;
}

const COUNTRY_EN_MAP: Record<string, string> = {
  Chile: 'Chile',
  España: 'Spain',
  'Estados Unidos': 'United States',
  'EE.UU.': 'United States',
  Perú: 'Peru',
  México: 'Mexico',
  Argentina: 'Argentina',
  Italia: 'Italy',
  Sudáfrica: 'South Africa',
  Brasil: 'Brazil',
  Australia: 'Australia',
  Francia: 'France',
  Turquía: 'Turkey',
  'Nueva Zelanda': 'New Zealand',
  Ecuador: 'Ecuador',
  Colombia: 'Colombia',
  Marruecos: 'Morocco',
  Portugal: 'Portugal',
  Grecia: 'Greece',
  Polonia: 'Poland',
};

export function countryDisplayName(country: string, lang: AdminLang): string {
  if (lang === 'es') return country;
  return COUNTRY_EN_MAP[country] || country;
}
