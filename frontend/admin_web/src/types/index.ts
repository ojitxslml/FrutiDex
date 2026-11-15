export interface HarvestWindow {
  id?: number;
  varietyId?: number;
  country: string;
  countryCode?: string;
  hemisphere: number; // 1 = South, 2 = North
  startWeek: number;
  endWeek: number;
  peakWeek?: number;
  regionName?: string;
  region?: string;
}

export interface Species {
  id: number;
  scientificName?: string;
  iconName?: string;
  commonName: string;
  name?: string; // convenient alias for commonName
  nameEn?: string;
  season?: string;
  description?: string;
  imageUrl?: string;
  photoUrl?: string;
  varietiesCount?: number;
  translations?: Record<string, { commonName?: string; description?: string }>;
}

export interface Variety {
  id: number;
  speciesId: number;
  speciesCommonName?: string;
  name: string;
  nameEn?: string;
  breederOrigin?: string;
  description?: string;
  skinColorDescription?: string;
  brixMin?: number;
  brixMax?: number;
  brixDegrees?: number; // convenient average / primary Brix value
  acidityLevel?: number;
  caliberStandard?: string;
  caliber?: string; // convenient alias
  hexColorSample?: string;
  colorHex?: string; // convenient alias
  imageUrl?: string;
  photoUrl?: string; // convenient alias
  harvestWindows: HarvestWindow[];
  translations?: Record<string, { description?: string; skinColorDescription?: string }>;
}

export interface User {
  id: string;
  email: string;
  displayName: string;
  role: 'Admin' | 'User';
  token?: string;
}

export interface DashboardStats {
  totalSpecies: number;
  totalVarieties: number;
  totalHarvestWindows: number;
  totalCountries: number;
  activeHarvestThisWeek: number;
  averageBrix: number;
}
