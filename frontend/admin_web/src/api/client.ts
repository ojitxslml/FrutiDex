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

export const SPECIES_DEFAULT_PHOTOS: Record<string, string> = {
  cherry: 'https://images.unsplash.com/photo-1559181567-c3190ca9959b?auto=format&fit=crop&w=600&q=80',
  apple: 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?auto=format&fit=crop&w=600&q=80',
  grape: 'https://images.unsplash.com/photo-1537640538966-79f369143f8f?auto=format&fit=crop&w=600&q=80',
  blueberry: 'https://images.unsplash.com/photo-1498557850523-fd3d118b962e?auto=format&fit=crop&w=600&q=80',
  avocado: 'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?auto=format&fit=crop&w=600&q=80',
  peach: 'https://images.unsplash.com/photo-1639038314084-633ef7f24492?auto=format&fit=crop&w=600&q=80',
  pear: 'https://images.unsplash.com/photo-1615484477778-ca3b77940c25?auto=format&fit=crop&w=600&q=80',
  plum: 'https://images.unsplash.com/photo-1564750497011-ead0ce4b9448?auto=format&fit=crop&w=600&q=80',
  apricot: 'https://images.unsplash.com/photo-1501746877-14782df58970?auto=format&fit=crop&w=600&q=80',
  orange: 'https://images.unsplash.com/photo-1547514701-42782101795e?auto=format&fit=crop&w=600&q=80',
  lemon: 'https://images.unsplash.com/photo-1534531173927-aeb928d54385?auto=format&fit=crop&w=600&q=80',
  mandarin: 'https://images.unsplash.com/photo-1557800636-894a64c1696f?auto=format&fit=crop&w=600&q=80',
  mango: 'https://images.unsplash.com/photo-1553279768-865429fa0078?auto=format&fit=crop&w=600&q=80',
  strawberry: 'https://images.unsplash.com/photo-1464965911861-746a04b4bca6?auto=format&fit=crop&w=600&q=80',
  banana: 'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?auto=format&fit=crop&w=600&q=80',
  pineapple: 'https://images.unsplash.com/photo-1550258987-190a2d41a8ba?auto=format&fit=crop&w=600&q=80',
  fig: 'https://images.unsplash.com/photo-1635341814161-d696d538542c?auto=format&fit=crop&w=600&q=80',
  olive: 'https://images.unsplash.com/photo-1634657443172-efbae44fd04b?auto=format&fit=crop&w=600&q=80',
  almond: 'https://images.unsplash.com/photo-1641430470762-13c3489762e7?auto=format&fit=crop&w=600&q=80',
  grapefruit: 'https://images.unsplash.com/photo-1577234286642-fc512a5f8f11?auto=format&fit=crop&w=600&q=80',
  kiwi: 'https://images.unsplash.com/photo-1585059895524-72359e06133a?auto=format&fit=crop&w=600&q=80',
  raspberry: 'https://images.unsplash.com/photo-1563377233016-bf8238cd43a2?auto=format&fit=crop&w=600&q=80',
  pomegranate: 'https://images.unsplash.com/photo-1654648742474-7f22ca616d0b?auto=format&fit=crop&w=600&q=80',
  walnut: 'https://images.unsplash.com/photo-1524593000379-d4729b2c4f99?auto=format&fit=crop&w=600&q=80',
};

// Map Variety backend DTO to frontend Variety with aliases
function normalizeVariety(v: any): Variety {
  const brixDeg = v.brixDegrees ?? (v.brixMin && v.brixMax ? (v.brixMin + v.brixMax) / 2 : (v.brixMin ?? 16));
  const windows = (v.harvestWindows || []).map((w: any) => ({
    ...w,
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
  };
}

function normalizeSpecies(s: any): Species {
  const icon = (s.iconName || '').toLowerCase();
  const defaultImg = SPECIES_DEFAULT_PHOTOS[icon] || '';
  const img = s.imageUrl || s.photoUrl || defaultImg;
  return {
    ...s,
    name: s.commonName || s.name,
    commonName: s.commonName || s.name,
    nameEn: s.translations?.en?.commonName || s.nameEn,
    imageUrl: img,
    photoUrl: img,
  };
}

export const speciesApi = {
  async getAll(): Promise<Species[]> {
    try {
      const res = await apiClient.get<Species[]>('/species');
      if (Array.isArray(res.data) && res.data.length > 0) {
        return res.data.map(normalizeSpecies);
      }
      return fallbackSpecies;
    } catch {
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
      console.warn('API create error, using local fallback:', err);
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
      console.warn('API update error, using local fallback:', err);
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

  async delete(id: number | string): Promise<void> {
    try {
      await apiClient.delete(`/species/${id}`);
    } catch {
      // Handled locally
    }
  },
};

export const varietiesApi = {
  async getAll(): Promise<Variety[]> {
    try {
      const res = await apiClient.get<Variety[]>('/varieties');
      if (Array.isArray(res.data) && res.data.length > 0) {
        return res.data.map(normalizeVariety);
      }
      return fallbackVarieties;
    } catch {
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
      const res = await apiClient.post<Variety>('/varieties', data);
      return normalizeVariety(res.data);
    } catch {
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
      const res = await apiClient.put<Variety>(`/varieties/${id}`, data);
      return normalizeVariety(res.data);
    } catch {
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
      headers: {
        'Content-Type': 'multipart/form-data',
      },
    });
    return res.data.url;
  },

  async uploadVariety(file: File): Promise<string> {
    const formData = new FormData();
    formData.append('file', file);
    const res = await apiClient.post<{ url: string }>('/media/upload/variety', formData, {
      headers: {
        'Content-Type': 'multipart/form-data',
      },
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
