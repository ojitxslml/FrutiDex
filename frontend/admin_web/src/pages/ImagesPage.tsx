import { CatalogPhoto } from '../components/images/CatalogPhoto';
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
  Cloud
} from 'lucide-react';
import { Species, Variety } from '../types';
import { speciesApi, varietiesApi } from '../api/client';
import { fallbackSpecies, fallbackVarieties } from '../data/fallbackCatalog';
import { ImagePicker, useImageSelection } from '../components/images/ImagePicker';
import { useAuth } from '../context/AuthContext';

export const ImagesPage: React.FC = () => {
  const { isDemoMode } = useAuth();
  const [canEdit, setCanEdit] = useState(false);
  const [speciesList, setSpeciesList] = useState<Species[]>(fallbackSpecies);
  const [varietiesList, setVarietiesList] = useState<Variety[]>(fallbackVarieties);
  const [tab, setTab] = useState<'all' | 'species' | 'varieties'>('all');
  const [searchTerm, setSearchTerm] = useState('');
  const [editingItem, setEditingItem] = useState<{ type: 'species' | 'variety'; id: number; name: string; currentUrl: string } | null>(null);
  const image = useImageSelection();
  const [notification, setNotification] = useState<{ type: 'success' | 'error'; message: string } | null>(null);
  const [isSaving, setIsSaving] = useState(false);
  useEffect(() => {
    const fetchData = async () => {
      try {
        const [specRes, varRes] = await Promise.all([
          speciesApi.getAll(false),
          varietiesApi.getAll(false)
        ]);
        setSpeciesList(specRes);
        setVarietiesList(varRes);
        setCanEdit(!isDemoMode);
      } catch (err) {
        console.warn('Usando catálogo local para imágenes', err);
      }
    };

    fetchData();
  }, [isDemoMode]);

  const handleOpenEdit = (type: 'species' | 'variety', item: Species | Variety) => {
    if (!canEdit) {
      setNotification({ type: 'error', message: 'Conéctate al catálogo con una cuenta de administrador para cambiar las fotos.' });
      return;
    }
    setNotification(null);
    const current = item.imageUrl || item.photoUrl || '';
    
    setEditingItem({
      type,
      id: item.id,
      name: item.name || (item as Species).commonName || '',
      currentUrl: current
    });
    image.reset();
  };

  const handleSaveImage = async () => {
    if (!editingItem || !canEdit || isSaving) return;
    setIsSaving(true);
    setNotification(null);

    try {
      const url = await image.resolve(editingItem.type);
      if (!url) return;
      if (editingItem.type === 'species') {
        await speciesApi.updateImage(editingItem.id, url);
        setSpeciesList(items => items.map(item => item.id === editingItem.id
          ? { ...item, imageUrl: url, photoUrl: url } : item));
      } else {
        await varietiesApi.updateImage(editingItem.id, url);
        setVarietiesList(items => items.map(item => item.id === editingItem.id
          ? { ...item, imageUrl: url, photoUrl: url } : item));
      }
      setNotification({ type: 'success', message: 'Fotografía actualizada en el catálogo.' });
      setEditingItem(null);
    } catch (error: any) {
      setNotification({
        type: 'error',
        message: error?.response?.data?.message || error.message || 'No se pudo guardar la fotografía.',
      });
    } finally {
      setIsSaving(false);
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
                const img = sp.imageUrl || sp.photoUrl;
                const name = sp.name || sp.commonName;

                return (
                  <div
                    key={`species-${sp.id}`}
                    onClick={() => handleOpenEdit('species', sp)}
                    className="group bg-white rounded-2xl overflow-hidden border border-slate-200 hover:border-emerald-500 hover:shadow-lg transition cursor-pointer flex flex-col relative"
                  >
                    <div className="h-32 w-full bg-slate-100 relative overflow-hidden">
                      <CatalogPhoto
                        src={img}
                        alt={name}
                        className="w-full h-full object-cover group-hover:scale-108 transition duration-300"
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
                const img = v.photoUrl || v.imageUrl;
                const spObj = speciesList.find(s => s.id === v.speciesId);
                const color = v.colorHex || v.hexColorSample;

                return (
                  <div
                    key={`var-${v.id}`}
                    onClick={() => handleOpenEdit('variety', v)}
                    className="group bg-white rounded-2xl overflow-hidden border border-slate-200 hover:border-emerald-500 hover:shadow-lg transition cursor-pointer flex flex-col relative"
                  >
                    <div className="h-32 w-full bg-slate-100 relative overflow-hidden">
                      <CatalogPhoto
                        src={img}
                        alt={v.name}
                        className="w-full h-full object-cover group-hover:scale-108 transition duration-300"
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
                onClick={() => setEditingItem(null)} disabled={isSaving}
                className="text-slate-400 hover:text-slate-600 p-1.5 rounded-lg cursor-pointer"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            <div className="p-6 space-y-5">
              <ImagePicker source={image.source} onChange={image.setSource}
                currentUrl={editingItem.currentUrl} disabled={isSaving} />

              {notification?.type === 'error' && (
                <p role="alert" className="text-sm text-rose-700">{notification.message}</p>
              )}

              {/* Action buttons */}
              <div className="pt-3 border-t border-slate-100 flex items-center justify-end gap-3">
                <button
                  type="button"
                  onClick={() => setEditingItem(null)} disabled={isSaving || image.source.mode === "keep"}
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

