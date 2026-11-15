import React, { useState, useEffect } from 'react';
import { 
  Image as ImageIcon, 
  Search, 
  Filter, 
  Edit3, 
  Check, 
  ExternalLink, 
  Sparkles, 
  RefreshCw, 
  CheckCircle2, 
  AlertCircle,
  X,
  Layers,
  Sprout,
  Upload,
  Loader2,
  Cloud
} from 'lucide-react';
import { Species, Variety } from '../types';
import { speciesApi, varietiesApi, mediaApi, SPECIES_DEFAULT_PHOTOS } from '../api/client';
import { fallbackSpecies, fallbackVarieties } from '../data/fallbackCatalog';

// Curated verified preset bank for easy 1-click swapping
const PHOTO_PRESETS: Record<string, { label: string; url: string }[]> = {
  cherry: [
    { label: 'Cerezas caoba oscuras', url: 'https://images.unsplash.com/photo-1559181567-c3190ca9959b?auto=format&fit=crop&w=600&q=80' },
    { label: 'Cerezas frescas en rama', url: 'https://images.unsplash.com/photo-1528825871115-3581a5387919?auto=format&fit=crop&w=600&q=80' },
    { label: 'Cerezas bicolores Rainier', url: 'https://images.unsplash.com/photo-1530595467537-0b5996c41f2d?auto=format&fit=crop&w=600&q=80' }
  ],
  apple: [
    { label: 'Manzana verde ácida Granny', url: 'https://images.unsplash.com/photo-1590005354167-6da97870c757?auto=format&fit=crop&w=600&q=80' },
    { label: 'Manzana roja Honeycrisp / Gala', url: 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?auto=format&fit=crop&w=600&q=80' },
    { label: 'Manzana Fuji / Pink Lady', url: 'https://images.unsplash.com/photo-1579613832125-5d34a13ffe0a?auto=format&fit=crop&w=600&q=80' }
  ],
  grape: [
    { label: 'Uva blanca Sweet Globe', url: 'https://images.unsplash.com/photo-1528132596460-787bb7adfd5f?auto=format&fit=crop&w=600&q=80' },
    { label: 'Uva roja Crimson / Flame', url: 'https://images.unsplash.com/photo-1537640538966-79f369143f8f?auto=format&fit=crop&w=600&q=80' },
    { label: 'Uva negra Sable / Midnight', url: 'https://images.unsplash.com/photo-1596363505729-4190a9506133?auto=format&fit=crop&w=600&q=80' }
  ],
  blueberry: [
    { label: 'Arándano fresco en racimo', url: 'https://images.unsplash.com/photo-1498557850523-fd3d118b962e?auto=format&fit=crop&w=600&q=80' },
    { label: 'Arándanos maduros con flor de cera', url: 'https://images.unsplash.com/photo-1506459225024-1428097a7e18?auto=format&fit=crop&w=600&q=80' }
  ],
  avocado: [
    { label: 'Palta Hass con corte', url: 'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?auto=format&fit=crop&w=600&q=80' },
    { label: 'Paltas Hass en cosecha', url: 'https://images.unsplash.com/photo-1601039641847-7857b994d704?auto=format&fit=crop&w=600&q=80' }
  ],
  kiwi: [
    { label: 'Kiwi Hayward verde', url: 'https://images.unsplash.com/photo-1585059895524-72359e06133a?auto=format&fit=crop&w=600&q=80' },
    { label: 'Kiwi SunGold amarillo', url: 'https://images.unsplash.com/photo-1618897996318-5a901fa6ca71?auto=format&fit=crop&w=600&q=80' }
  ]
};

export const ImagesPage: React.FC = () => {
  const [speciesList, setSpeciesList] = useState<Species[]>(fallbackSpecies);
  const [varietiesList, setVarietiesList] = useState<Variety[]>(fallbackVarieties);
  const [tab, setTab] = useState<'all' | 'species' | 'varieties'>('all');
  const [searchTerm, setSearchTerm] = useState('');
  const [editingItem, setEditingItem] = useState<{ type: 'species' | 'variety'; id: number; name: string; currentUrl: string; iconOrSpecies?: string } | null>(null);
  const [newUrl, setNewUrl] = useState('');
  const [notification, setNotification] = useState<{ type: 'success' | 'error'; message: string } | null>(null);
  const [isSaving, setIsSaving] = useState(false);
  const [isUploading, setIsUploading] = useState(false);

  const handleFileUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file || !editingItem) return;

    setIsUploading(true);
    try {
      const url = editingItem.type === 'species'
        ? await mediaApi.uploadSpecies(file)
        : await mediaApi.uploadVariety(file);
      setNewUrl(url);
    } catch (err: any) {
      console.error(err);
      setNotification({
        type: 'error',
        message: 'Error al subir la imagen a Azure Blob Storage.'
      });
    } finally {
      setIsUploading(false);
      e.target.value = '';
    }
  };

  useEffect(() => {
    const fetchData = async () => {
      try {
        const [specRes, varRes] = await Promise.all([
          speciesApi.getAll(),
          varietiesApi.getAll()
        ]);
        if (specRes && specRes.length > 0) setSpeciesList(specRes);
        if (varRes && varRes.length > 0) setVarietiesList(varRes);
      } catch (err) {
        console.warn('Usando catálogo local para imágenes', err);
      }
    };

    fetchData();
  }, []);

  const handleOpenEdit = (type: 'species' | 'variety', item: Species | Variety) => {
    const current = type === 'species' 
      ? (item as Species).imageUrl || (item as Species).photoUrl || ''
      : (item as Variety).imageUrl || (item as Variety).photoUrl || '';
    
    setEditingItem({
      type,
      id: item.id,
      name: item.name || (item as Species).commonName || '',
      currentUrl: current,
      iconOrSpecies: type === 'species' ? (item as Species).iconName : String((item as Variety).speciesId)
    });
    setNewUrl(current);
  };

  const handleSaveImage = async () => {
    if (!editingItem) return;
    setIsSaving(true);

    try {
      if (editingItem.type === 'species') {
        const updated = await speciesApi.update(editingItem.id, {
          imageUrl: newUrl,
          photoUrl: newUrl
        });
        setSpeciesList(prev => prev.map(s => s.id === editingItem.id ? { ...s, imageUrl: newUrl, photoUrl: newUrl } : s));
      } else {
        const updated = await varietiesApi.update(editingItem.id, {
          imageUrl: newUrl,
          photoUrl: newUrl
        });
        setVarietiesList(prev => prev.map(v => v.id === editingItem.id ? { ...v, imageUrl: newUrl, photoUrl: newUrl } : v));
      }

      setNotification({
        type: 'success',
        message: `Fotografía de "${editingItem.name}" actualizada con éxito.`
      });
      setEditingItem(null);
    } catch (err) {
      console.error(err);
      // Local fallback update
      if (editingItem.type === 'species') {
        setSpeciesList(prev => prev.map(s => s.id === editingItem.id ? { ...s, imageUrl: newUrl, photoUrl: newUrl } : s));
      } else {
        setVarietiesList(prev => prev.map(v => v.id === editingItem.id ? { ...v, imageUrl: newUrl, photoUrl: newUrl } : v));
      }
      setNotification({
        type: 'success',
        message: `Fotografía de "${editingItem.name}" actualizada localmente.`
      });
      setEditingItem(null);
    } finally {
      setIsSaving(false);
      setTimeout(() => setNotification(null), 4000);
    }
  };

  // Filtered items
  const filteredSpecies = speciesList.filter(s => 
    (s.name || s.commonName || '').toLowerCase().includes(searchTerm.toLowerCase()) ||
    (s.nameEn || '').toLowerCase().includes(searchTerm.toLowerCase())
  );

  const filteredVarieties = varietiesList.filter(v => 
    v.name.toLowerCase().includes(searchTerm.toLowerCase()) ||
    (v.description || '').toLowerCase().includes(searchTerm.toLowerCase())
  );

  return (
    <div className="space-y-6 animate-fadeIn">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-black text-slate-900 tracking-tight flex items-center gap-2.5">
            <ImageIcon className="w-7 h-7 text-emerald-600" />
            <span>Configuración y Gestor de Fotografías</span>
          </h1>
          <p className="text-xs text-slate-500 mt-1">
            Auditoría visual y actualización de todas las imágenes de especies y variedades que se muestran en el catálogo y la app móvil
          </p>
        </div>

        <div className="flex items-center gap-2 bg-white border border-slate-200 rounded-xl p-1 shadow-sm">
          <button
            onClick={() => setTab('all')}
            className={`px-3 py-1.5 rounded-lg text-xs font-bold transition cursor-pointer ${
              tab === 'all' ? 'bg-emerald-600 text-white' : 'text-slate-600 hover:text-slate-900'
            }`}
          >
            Todas ({speciesList.length + varietiesList.length})
          </button>
          <button
            onClick={() => setTab('species')}
            className={`px-3 py-1.5 rounded-lg text-xs font-bold transition cursor-pointer flex items-center gap-1.5 ${
              tab === 'species' ? 'bg-emerald-600 text-white' : 'text-slate-600 hover:text-slate-900'
            }`}
          >
            <Sprout className="w-3.5 h-3.5" />
            <span>Especies ({speciesList.length})</span>
          </button>
          <button
            onClick={() => setTab('varieties')}
            className={`px-3 py-1.5 rounded-lg text-xs font-bold transition cursor-pointer flex items-center gap-1.5 ${
              tab === 'varieties' ? 'bg-emerald-600 text-white' : 'text-slate-600 hover:text-slate-900'
            }`}
          >
            <Layers className="w-3.5 h-3.5" />
            <span>Variedades ({varietiesList.length})</span>
          </button>
        </div>
      </div>

      {/* Notification banner */}
      {notification && (
        <div className={`p-4 rounded-xl flex items-center gap-3 text-sm ${
          notification.type === 'success' 
            ? 'bg-emerald-50 text-emerald-800 border border-emerald-200' 
            : 'bg-rose-50 text-rose-800 border border-rose-200'
        }`}>
          {notification.type === 'success' ? (
            <CheckCircle2 className="w-5 h-5 text-emerald-600 flex-shrink-0" />
          ) : (
            <AlertCircle className="w-5 h-5 text-rose-600 flex-shrink-0" />
          )}
          <span>{notification.message}</span>
        </div>
      )}

      {/* Search Bar */}
      <div className="bg-white p-4 rounded-2xl border border-slate-200/80 shadow-sm flex items-center justify-between">
        <div className="relative w-full max-w-md">
          <div className="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-slate-400">
            <Search className="w-4 h-4" />
          </div>
          <input
            type="text"
            placeholder="Buscar cultivo o variedad para cambiar su fotografía..."
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            className="w-full pl-10 pr-4 py-2 bg-slate-50 border border-slate-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:bg-white transition"
          />
        </div>
        <span className="text-xs text-slate-500 font-medium px-3 py-1.5 bg-slate-100 rounded-lg hidden sm:block">
          Haz clic en cualquier fotografía para editarla o cambiarla
        </span>
      </div>

      {/* Grid of Images */}
      <div className="space-y-8">
        {/* SPECIES SECTION */}
        {(tab === 'all' || tab === 'species') && (
          <div>
            <div className="flex items-center justify-between mb-4">
              <h2 className="text-base font-bold text-slate-900 flex items-center gap-2">
                <Sprout className="w-5 h-5 text-emerald-600" />
                <span>Fotografías de Especies Botánicas ({filteredSpecies.length})</span>
              </h2>
            </div>

            <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-6 gap-4">
              {filteredSpecies.map(sp => {
                const img = sp.imageUrl || sp.photoUrl || SPECIES_DEFAULT_PHOTOS[(sp.iconName || '').toLowerCase()] || 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?auto=format&fit=crop&w=400&q=80';
                const name = sp.name || sp.commonName;

                return (
                  <div
                    key={`species-${sp.id}`}
                    onClick={() => handleOpenEdit('species', sp)}
                    className="group bg-white rounded-2xl overflow-hidden border border-slate-200 hover:border-emerald-500 hover:shadow-lg transition cursor-pointer flex flex-col relative"
                  >
                    <div className="h-32 w-full bg-slate-100 relative overflow-hidden">
                      <img
                        src={img}
                        alt={name}
                        className="w-full h-full object-cover group-hover:scale-108 transition duration-300"
                        onError={(e) => {
                          (e.target as HTMLImageElement).src = 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?auto=format&fit=crop&w=400&q=80';
                        }}
                      />
                      <div className="absolute inset-0 bg-slate-950/0 group-hover:bg-slate-950/40 transition flex items-center justify-center opacity-0 group-hover:opacity-100">
                        <span className="inline-flex items-center gap-1.5 bg-white text-slate-900 text-xs font-bold px-2.5 py-1 rounded-lg shadow">
                          <Edit3 className="w-3.5 h-3.5 text-emerald-600" />
                          <span>Cambiar</span>
                        </span>
                      </div>
                      <span className="absolute top-2 left-2 px-2 py-0.5 rounded text-[10px] font-bold bg-white/90 text-slate-800 shadow">
                        Especie
                      </span>
                    </div>

                    <div className="p-2.5 text-center flex-1 flex flex-col justify-between">
                      <h3 className="font-bold text-xs text-slate-900 group-hover:text-emerald-700 transition truncate">
                        {name}
                      </h3>
                      <p className="text-[10px] text-slate-400 font-mono italic truncate">
                        {sp.scientificName || sp.iconName}
                      </p>
                    </div>
                  </div>
                );
              })}
            </div>
          </div>
        )}

        {/* VARIETIES SECTION */}
        {(tab === 'all' || tab === 'varieties') && (
          <div>
            <div className="flex items-center justify-between mb-4">
              <h2 className="text-base font-bold text-slate-900 flex items-center gap-2">
                <Layers className="w-5 h-5 text-teal-600" />
                <span>Fotografías de Cultivares y Variedades ({filteredVarieties.length})</span>
              </h2>
            </div>

            <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-6 gap-4">
              {filteredVarieties.map(v => {
                const img = v.photoUrl || v.imageUrl || 'https://images.unsplash.com/photo-1528825871115-3581a5387919?w=400&auto=format&fit=crop&q=80';
                const spObj = speciesList.find(s => s.id === v.speciesId);
                const color = v.colorHex || v.hexColorSample;

                return (
                  <div
                    key={`var-${v.id}`}
                    onClick={() => handleOpenEdit('variety', v)}
                    className="group bg-white rounded-2xl overflow-hidden border border-slate-200 hover:border-emerald-500 hover:shadow-lg transition cursor-pointer flex flex-col relative"
                  >
                    <div className="h-32 w-full bg-slate-100 relative overflow-hidden">
                      <img
                        src={img}
                        alt={v.name}
                        className="w-full h-full object-cover group-hover:scale-108 transition duration-300"
                        onError={(e) => {
                          (e.target as HTMLImageElement).src = 'https://images.unsplash.com/photo-1528825871115-3581a5387919?w=400&auto=format&fit=crop&q=80';
                        }}
                      />
                      <div className="absolute inset-0 bg-slate-950/0 group-hover:bg-slate-950/40 transition flex items-center justify-center opacity-0 group-hover:opacity-100">
                        <span className="inline-flex items-center gap-1.5 bg-white text-slate-900 text-xs font-bold px-2.5 py-1 rounded-lg shadow">
                          <Edit3 className="w-3.5 h-3.5 text-emerald-600" />
                          <span>Cambiar</span>
                        </span>
                      </div>
                      <span className="absolute top-2 left-2 px-1.5 py-0.5 rounded text-[10px] font-bold bg-slate-900/80 backdrop-blur-sm text-emerald-400">
                        {spObj?.name || spObj?.commonName || 'Fruta'}
                      </span>
                      {color && (
                        <span
                          className="absolute top-2 right-2 w-3.5 h-3.5 rounded-full border border-white shadow"
                          style={{ backgroundColor: color }}
                        />
                      )}
                    </div>

                    <div className="p-2.5 text-center flex-1 flex flex-col justify-between">
                      <h3 className="font-bold text-xs text-slate-900 group-hover:text-emerald-700 transition truncate">
                        {v.name}
                      </h3>
                      <p className="text-[10px] text-slate-400 truncate">
                        {v.caliber || v.caliberStandard || 'Estándar'}
                      </p>
                    </div>
                  </div>
                );
              })}
            </div>
          </div>
        )}
      </div>

      {/* Quick Edit Modal */}
      {editingItem && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/60 backdrop-blur-xs p-4 overflow-y-auto">
          <div className="bg-white rounded-2xl shadow-2xl max-w-lg w-full overflow-hidden border border-slate-100 animate-in fade-in zoom-in-95 duration-150">
            <div className="px-6 py-4 border-b border-slate-100 flex items-center justify-between bg-slate-50">
              <div className="flex items-center gap-2">
                <ImageIcon className="w-5 h-5 text-emerald-600" />
                <h3 className="font-bold text-slate-800 text-base">
                  Cambiar Fotografía: {editingItem.name}
                </h3>
              </div>
              <button 
                onClick={() => setEditingItem(null)} 
                className="text-slate-400 hover:text-slate-600 p-1.5 rounded-lg cursor-pointer"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            <div className="p-6 space-y-5">
              {/* Image Preview & URL */}
              <div className="space-y-3">
                <div className="relative h-48 w-full rounded-2xl overflow-hidden bg-slate-100 border border-slate-200 shadow-inner flex items-center justify-center">
                  {newUrl ? (
                    <img
                      src={newUrl}
                      alt="Previa en vivo"
                      className="w-full h-full object-cover"
                      onError={(e) => {
                        (e.target as HTMLImageElement).src = 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?auto=format&fit=crop&w=600&q=80';
                      }}
                    />
                  ) : (
                    <span className="text-xs text-slate-400">Sin URL configurada</span>
                  )}
                  <span className="absolute bottom-2 right-2 px-2 py-0.5 rounded bg-black/70 text-white text-[10px] font-semibold">
                    Previsualización en tiempo real
                  </span>
                </div>

                <div className="flex items-center justify-between">
                  <label className="block text-xs font-semibold text-slate-700">
                    URL de la Fotografía (Azure Blob / HTTPS)
                  </label>

                  <label className="cursor-pointer inline-flex items-center gap-1.5 px-3 py-1 bg-sky-50 hover:bg-sky-100 text-sky-700 rounded-lg text-xs font-bold border border-sky-200 transition">
                    {isUploading ? (
                      <Loader2 className="w-3.5 h-3.5 animate-spin text-sky-600" />
                    ) : (
                      <Upload className="w-3.5 h-3.5 text-sky-600" />
                    )}
                    <span>{isUploading ? 'Subiendo a Azure...' : 'Subir desde mi PC'}</span>
                    <input
                      type="file"
                      accept="image/*"
                      onChange={handleFileUpload}
                      className="hidden"
                      disabled={isUploading}
                    />
                  </label>
                </div>
                <input
                  type="url"
                  value={newUrl}
                  onChange={(e) => setNewUrl(e.target.value)}
                  placeholder="https://frutidexstorage.blob.core.windows.net/... o URL web"
                  className="w-full text-xs px-3 py-2.5 border border-slate-300 rounded-xl focus:ring-2 focus:ring-emerald-500 outline-none font-mono"
                />
              </div>

              {/* Suggestions Presets */}
              <div className="space-y-2">
                <label className="text-xs font-bold text-slate-700 uppercase tracking-wider flex items-center gap-1.5">
                  <Sparkles className="w-3.5 h-3.5 text-amber-500" />
                  <span>Sugerencias de Fotografías Verificadas</span>
                </label>
                <div className="grid grid-cols-2 gap-2 max-h-36 overflow-y-auto p-1 bg-slate-50 rounded-xl border border-slate-200">
                  {Object.entries(PHOTO_PRESETS).flatMap(([key, presets]) => 
                    presets.map((p, idx) => (
                      <button
                        key={`${key}-${idx}`}
                        type="button"
                        onClick={() => setNewUrl(p.url)}
                        className={`p-2 rounded-lg text-left text-xs transition border flex items-center gap-2 cursor-pointer ${
                          newUrl === p.url
                            ? 'bg-emerald-50 border-emerald-500 text-emerald-900 font-semibold'
                            : 'bg-white border-slate-200 hover:bg-slate-100 text-slate-700'
                        }`}
                      >
                        <img src={p.url} alt="" className="w-6 h-6 rounded object-cover shrink-0" />
                        <span className="truncate text-[11px]">{p.label}</span>
                      </button>
                    ))
                  )}
                </div>
              </div>

              {/* Action buttons */}
              <div className="pt-3 border-t border-slate-100 flex items-center justify-end gap-3">
                <button
                  type="button"
                  onClick={() => setEditingItem(null)}
                  className="px-4 py-2 border border-slate-300 text-slate-700 text-xs font-semibold rounded-xl hover:bg-slate-50 transition cursor-pointer"
                >
                  Cancelar
                </button>
                <button
                  type="button"
                  onClick={handleSaveImage}
                  disabled={isSaving}
                  className="px-5 py-2 bg-emerald-600 hover:bg-emerald-500 text-white text-xs font-bold rounded-xl shadow-md shadow-emerald-600/20 transition flex items-center gap-1.5 cursor-pointer disabled:opacity-50"
                >
                  <Check className="w-4 h-4" />
                  <span>{isSaving ? 'Guardando...' : 'Aplicar Fotografía'}</span>
                </button>
              </div>
            </div>
          </div>
        </div>
      )}
    </div>
  );
};

