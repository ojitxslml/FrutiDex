import axios from 'axios';
import { Species, Variety } from '../types';
import { fallbackSpecies, fallbackVarieties } from '../data/fallbackCatalog';

const API_BASE_URL = import.meta.env.VITE_API_URL || '/api';

export const apiClient = axios.create({
  baseURL: API_BASE_URL,
  headers: {
    'Content-Type': 'application/json',
  },
  timeout: 5000,
});

// Interceptor para inyectar token JWT automáticamente
apiClient.interceptors.request.use((config) => {
  const token = localStorage.getItem('frutidex_token');
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

// Interceptor para manejo de 401
apiClient.interceptors.response.use(
  (response) => response,
  (error) => {
    if (error.response?.status === 401) {
      localStorage.removeItem('frutidex_token');
      localStorage.removeItem('frutidex_user');
      if (!window.location.pathname.includes('/login')) {
        window.location.href = '/login';
      }
    }
    return Promise.reject(error);
  }
);

function translationsByLanguage(translations: any) {
  return Array.isArray(translations)
    ? Object.fromEntries(translations.map(item => [item.languageCode, item]))
    : translations;
}

function varietyPayload(data: Partial<Variety>) {
  return {
    ...data,
    translations: Object.entries(data.translations ?? {}).map(([languageCode, value]) => ({
      ...value,
      languageCode,
    })),
  };
}

function isDemoMode() {
  return localStorage.getItem('frutidex_demo') === 'true';
}

// Map Variety backend DTO to frontend Variety with aliases
function normalizeVariety(v: any): Variety {
  const brixDeg = v.brixDegrees ?? (v.brixMin && v.brixMax ? (v.brixMin + v.brixMax) / 2 : (v.brixMin ?? 16));
  const windows = (v.harvestWindows || []).map((w: any) => ({
    ...w,
    hemisphere: w.hemisphere === "North" ? 2 : w.hemisphere === "South" ? 1 : w.hemisphere,
    countryCode: w.countryCode || (w.country === 'Chile' ? 'CL' : w.country === 'Perú' ? 'PE' : w.country === 'España' ? 'ES' : w.country === 'Estados Unidos' ? 'US' : w.country === 'México' ? 'MX' : w.country === 'Argentina' ? 'AR' : w.country === 'Italia' ? 'IT' : w.country === 'Nueva Zelanda' ? 'NZ' : 'CL'),
    peakWeek: w.peakWeek || Math.round((w.startWeek + w.endWeek) / 2)
  }));

  return {
    ...v,
    name: v.name,
    photoUrl: v.imageUrl || v.photoUrl,
    imageUrl: v.imageUrl || v.photoUrl,
    colorHex: v.hexColorSample || v.colorHex,
    hexColorSample: v.hexColorSample || v.colorHex,
    caliber: v.caliberStandard || v.caliber,
    caliberStandard: v.caliberStandard || v.caliber,
    brixDegrees: brixDeg,
    harvestWindows: windows,
    translations: translationsByLanguage(v.translations),
  };
}

function normalizeSpecies(s: any): Species {
  const img = s.imageUrl || s.photoUrl;
  const translations = translationsByLanguage(s.translations);
  return {
    ...s,
    name: s.commonName || s.name,
    commonName: s.commonName || s.name,
    nameEn: translations?.en?.commonName || s.nameEn,
    translations,
    imageUrl: img,
    photoUrl: img,
  };
}

export const speciesApi = {
  async getAll(allowFallback = true): Promise<Species[]> {
    try {
      const res = await apiClient.get<Species[]>('/species');
      if (Array.isArray(res.data) && res.data.length > 0) {
        return res.data.map(normalizeSpecies);
      }
      if (!allowFallback) return [];
      return fallbackSpecies;
    } catch (error) {
      if (!allowFallback) throw error;
      return fallbackSpecies;
    }
  },

  async getById(id: number | string): Promise<Species | null> {
    try {
      const res = await apiClient.get<Species>(`/species/${id}`);
      return normalizeSpecies(res.data);
    } catch {
      return fallbackSpecies.find((s) => s.id === Number(id)) || null;
    }
  },

  async create(data: Partial<Species>): Promise<Species> {
    const translations = Array.isArray((data as any).translations)
      ? (data as any).translations
      : [
          {
            languageCode: 'es',
            commonName: data.commonName || data.name || '',
            description: data.description || '',
          },
          {
            languageCode: 'en',
            commonName: data.nameEn || data.commonName || data.name || '',
            description: (data as any).translations?.en?.description || data.description || '',
          }
        ];

    const payload = {
      scientificName: data.scientificName,
      iconName: data.iconName || 'cherry',
      imageUrl: data.imageUrl || data.photoUrl,
      translations,
    };

    try {
      const res = await apiClient.post<Species>('/species', payload);
      return normalizeSpecies(res.data);
    } catch (err) {
      if (!isDemoMode()) throw err;
      const newSpecies: Species = {
        id: Date.now(),
        commonName: data.commonName || data.name || 'Nueva Especie',
        name: data.name || data.commonName || 'Nueva Especie',
        scientificName: data.scientificName,
        iconName: data.iconName || 'cherry',
        imageUrl: data.imageUrl || data.photoUrl,
        photoUrl: data.imageUrl || data.photoUrl,
        description: data.description,
        varietiesCount: 0,
      };
      return newSpecies;
    }
  },

  async update(id: number | string, data: Partial<Species>): Promise<Species> {
    const translations = Array.isArray((data as any).translations)
      ? (data as any).translations
      : [
          {
            languageCode: 'es',
            commonName: data.commonName || data.name || '',
            description: data.description || '',
          },
          {
            languageCode: 'en',
            commonName: data.nameEn || data.commonName || data.name || '',
            description: (data as any).translations?.en?.description || data.description || '',
          }
        ];

    const payload = {
      scientificName: data.scientificName,
      iconName: data.iconName || 'cherry',
      imageUrl: data.imageUrl || data.photoUrl,
      translations,
    };

    try {
      const res = await apiClient.put<Species>(`/species/${id}`, payload);
      return normalizeSpecies(res.data);
    } catch (err) {
      if (!isDemoMode()) throw err;
      return {
        id: Number(id),
        commonName: data.commonName || data.name || 'Especie Actualizada',
        name: data.name || data.commonName || 'Especie Actualizada',
        scientificName: data.scientificName,
        iconName: data.iconName || 'cherry',
        imageUrl: data.imageUrl || data.photoUrl,
        photoUrl: data.imageUrl || data.photoUrl,
        description: data.description,
        varietiesCount: data.varietiesCount ?? 1,
      };
    }
  },

  async updateImage(id: number, imageUrl: string): Promise<void> {
    await apiClient.put(`/species/${id}/image`, { imageUrl });
  },

  async delete(id: number | string): Promise<void> {
    try {
      await apiClient.delete(`/species/${id}`);
    } catch {
      // Handled locally
    }
  },
};

export const varietiesApi = {
  async getAll(allowFallback = true): Promise<Variety[]> {
    try {
      const res = await apiClient.get<Variety[]>('/varieties');
      if (Array.isArray(res.data) && res.data.length > 0) {
        return res.data.map(normalizeVariety);
      }
      if (!allowFallback) return [];
      return fallbackVarieties;
    } catch (error) {
      if (!allowFallback) throw error;
      return fallbackVarieties;
    }
  },

  async getById(id: number | string): Promise<Variety | null> {
    try {
      const res = await apiClient.get<Variety>(`/varieties/${id}`);
      return normalizeVariety(res.data);
    } catch {
      return fallbackVarieties.find((v) => v.id === Number(id)) || null;
    }
  },

  async create(data: Partial<Variety>): Promise<Variety> {
    try {
      const res = await apiClient.post<Variety>('/varieties', varietyPayload(data));
      return normalizeVariety(res.data);
    } catch (error) {
      if (!isDemoMode()) throw error;
      const newVar: Variety = {
        id: Date.now(),
        speciesId: data.speciesId || 1,
        name: data.name || 'Nuevo Cultivar',
        description: data.description,
        breederOrigin: data.breederOrigin,
        brixMin: data.brixMin || 16,
        brixMax: data.brixMax || 20,
        brixDegrees: data.brixDegrees || 18,
        acidityLevel: data.acidityLevel,
        caliberStandard: data.caliberStandard || data.caliber || '28-30mm',
        caliber: data.caliber || data.caliberStandard || '28-30mm',
        hexColorSample: data.hexColorSample || data.colorHex || '#5C061C',
        colorHex: data.colorHex || data.hexColorSample || '#5C061C',
        imageUrl: data.imageUrl || data.photoUrl,
        photoUrl: data.photoUrl || data.imageUrl,
        harvestWindows: data.harvestWindows || [],
      };
      return newVar;
    }
  },

  async update(id: number | string, data: Partial<Variety>): Promise<Variety> {
    try {
      const res = await apiClient.put<Variety>(`/varieties/${id}`, varietyPayload(data));
      return normalizeVariety(res.data);
    } catch (error) {
      if (!isDemoMode()) throw error;
      return {
        id: Number(id),
        speciesId: data.speciesId || 1,
        name: data.name || 'Cultivar Actualizado',
        description: data.description,
        breederOrigin: data.breederOrigin,
        brixMin: data.brixMin,
        brixMax: data.brixMax,
        brixDegrees: data.brixDegrees || 18,
        caliber: data.caliber,
        caliberStandard: data.caliberStandard,
        hexColorSample: data.hexColorSample,
        colorHex: data.colorHex,
        imageUrl: data.imageUrl,
        photoUrl: data.photoUrl,
        harvestWindows: data.harvestWindows || [],
      };
    }
  },

  async updateImage(id: number, imageUrl: string): Promise<void> {
    await apiClient.put(`/varieties/${id}/image`, { imageUrl });
  },

  async delete(id: number | string): Promise<void> {
    try {
      await apiClient.delete(`/varieties/${id}`);
    } catch {
      // Handled locally
    }
  },
};

export const mediaApi = {
  async uploadSpecies(file: File): Promise<string> {
    const formData = new FormData();
    formData.append('file', file);
    const res = await apiClient.post<{ url: string }>('/media/upload/species', formData, {
      timeout: 30000,
      headers: { 'Content-Type': 'multipart/form-data' },
    });
    return res.data.url;
  },

  async uploadVariety(file: File): Promise<string> {
    const formData = new FormData();
    formData.append('file', file);
    const res = await apiClient.post<{ url: string }>('/media/upload/variety', formData, {
      timeout: 30000,
      headers: { 'Content-Type': 'multipart/form-data' },
    });
    return res.data.url;
  },
};

export const checkHealth = async (): Promise<boolean> => {
  try {
    const res = await apiClient.get('/species', { timeout: 3000 });
    return res.status === 200;
  } catch {
    return false;
  }
};
