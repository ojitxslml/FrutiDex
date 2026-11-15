import React, { useState, useEffect } from 'react';
import { X, Save, AlertCircle, Image as ImageIcon, Sparkles, Upload, Loader2, Cloud } from 'lucide-react';
import { Species } from '../../types';
import { mediaApi } from '../../api/client';

interface SpeciesModalProps {
  isOpen: boolean;
  onClose: () => void;
  onSave: (speciesData: Partial<Species>) => Promise<void>;
  species?: Species | null;
}

const AVAILABLE_ICONS = [
  'cherry', 'apple', 'grape', 'blueberry', 'avocado', 'peach', 
  'pear', 'plum', 'apricot', 'orange', 'lemon', 'mandarin', 
  'mango', 'strawberry', 'banana', 'pineapple', 'fig', 'olive', 
  'almond', 'grapefruit', 'kiwi', 'raspberry', 'pomegranate', 'walnut'
];

const SPECIES_DEFAULT_PHOTOS: Record<string, string> = {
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

export const SpeciesModal: React.FC<SpeciesModalProps> = ({ isOpen, onClose, onSave, species }) => {
  const [commonName, setCommonName] = useState('');
  const [commonNameEn, setCommonNameEn] = useState('');
  const [scientificName, setScientificName] = useState('');
  const [iconName, setIconName] = useState('cherry');
  const [season, setSeason] = useState('Verano');
  const [imageUrl, setImageUrl] = useState('');
  const [descriptionEs, setDescriptionEs] = useState('');
  const [descriptionEn, setDescriptionEn] = useState('');
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [isUploading, setIsUploading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    if (species) {
      setCommonName(species.commonName || species.name || '');
      setCommonNameEn(species.nameEn || species.translations?.en?.commonName || '');
      setScientificName(species.scientificName || '');
      const icon = species.iconName || 'cherry';
      setIconName(icon);
      setSeason(species.season || 'Verano');
      setImageUrl(species.imageUrl || species.photoUrl || SPECIES_DEFAULT_PHOTOS[icon] || '');
      setDescriptionEs(species.description || '');
      setDescriptionEn(species.translations?.en?.description || '');
    } else {
      setCommonName('');
      setCommonNameEn('');
      setScientificName('');
      setIconName('cherry');
      setSeason('Verano');
      setImageUrl(SPECIES_DEFAULT_PHOTOS['cherry'] || '');
      setDescriptionEs('');
      setDescriptionEn('');
    }
    setError(null);
  }, [species, isOpen]);

  if (!isOpen) return null;

  const handleIconChange = (newIcon: string) => {
    setIconName(newIcon);
    // Auto-fill suggested verified photo if image is empty or default
    if (!imageUrl || Object.values(SPECIES_DEFAULT_PHOTOS).includes(imageUrl)) {
      if (SPECIES_DEFAULT_PHOTOS[newIcon]) {
        setImageUrl(SPECIES_DEFAULT_PHOTOS[newIcon]);
      }
    }
  };

  const handleApplyPreset = () => {
    if (SPECIES_DEFAULT_PHOTOS[iconName]) {
      setImageUrl(SPECIES_DEFAULT_PHOTOS[iconName]);
    }
  };

  const handleFileUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file) return;

    setIsUploading(true);
    setError(null);
    try {
      const uploadedUrl = await mediaApi.uploadSpecies(file);
      setImageUrl(uploadedUrl);
    } catch (err: any) {
      console.error(err);
      setError(err?.response?.data?.message || 'Error al subir la imagen a Azure Blob Storage.');
    } finally {
      setIsUploading(false);
      e.target.value = '';
    }
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!commonName.trim()) {
      setError('El nombre común en español es obligatorio.');
      return;
    }

    try {
      setIsSubmitting(true);
      setError(null);
      await onSave({
        id: species?.id,
        commonName,
        name: commonName,
        nameEn: commonNameEn || commonName,
        scientificName,
        iconName,
        season,
        imageUrl,
        photoUrl: imageUrl,
        description: descriptionEs,
        translations: [
          { languageCode: 'es', commonName, description: descriptionEs },
          { languageCode: 'en', commonName: commonNameEn || commonName, description: descriptionEn || descriptionEs }
        ] as any
      });
      onClose();
    } catch (err: any) {
      setError(err?.response?.data?.message || err.message || 'Error al guardar la especie.');
    } finally {
      setIsSubmitting(false);
    }
  };

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/60 backdrop-blur-xs p-4 overflow-y-auto">
      <div className="bg-white rounded-2xl shadow-2xl max-w-xl w-full overflow-hidden border border-slate-100 animate-in fade-in zoom-in-95 duration-150 my-8">
        <div className="px-6 py-4 border-b border-slate-100 flex items-center justify-between bg-slate-50">
          <div className="flex items-center gap-2">
            <div className="w-8 h-8 rounded-lg bg-emerald-600 flex items-center justify-center text-white font-bold text-sm">
              {commonName ? commonName.charAt(0) : 'E'}
            </div>
            <div>
              <h3 className="font-bold text-slate-800 text-base">
                {species ? `Editar Especie: ${species.commonName || species.name}` : 'Registrar Nueva Especie Botánica'}
              </h3>
              <p className="text-xs text-slate-500">Configuración botánica, nombres bilingües y fotografía</p>
            </div>
          </div>
          <button onClick={onClose} className="text-slate-400 hover:text-slate-600 p-1.5 rounded-lg cursor-pointer">
            <X className="w-5 h-5" />
          </button>
        </div>

        <form onSubmit={handleSubmit} className="p-6 space-y-4">
          {error && (
            <div className="p-3 bg-rose-50 border border-rose-200 text-rose-700 text-xs rounded-xl flex items-center gap-2">
              <AlertCircle className="w-4 h-4 shrink-0" />
              <span>{error}</span>
            </div>
          )}

          {/* Nombres Bilingües */}
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Nombre Común (Español) *</label>
              <input
                type="text"
                required
                value={commonName}
                onChange={(e) => setCommonName(e.target.value)}
                placeholder="ej. Cereza, Manzana, Kiwi..."
                className="w-full text-sm px-3 py-2 border border-slate-300 rounded-xl focus:ring-2 focus:ring-emerald-500 outline-none"
              />
            </div>
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Nombre en Inglés (English)</label>
              <input
                type="text"
                value={commonNameEn}
                onChange={(e) => setCommonNameEn(e.target.value)}
                placeholder="e.g. Sweet Cherry, Apple..."
                className="w-full text-sm px-3 py-2 border border-slate-300 rounded-xl focus:ring-2 focus:ring-emerald-500 outline-none"
              />
            </div>
          </div>

          {/* Taxonomía e Ícono */}
          <div className="grid grid-cols-1 sm:grid-cols-3 gap-4">
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Nombre Científico (Latín)</label>
              <input
                type="text"
                value={scientificName}
                onChange={(e) => setScientificName(e.target.value)}
                placeholder="ej. Prunus avium"
                className="w-full text-sm px-3 py-2 italic border border-slate-300 rounded-xl focus:ring-2 focus:ring-emerald-500 outline-none"
              />
            </div>
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Identificador / Ícono</label>
              <select
                value={iconName}
                onChange={(e) => handleIconChange(e.target.value)}
                className="w-full text-sm px-3 py-2 border border-slate-300 rounded-xl focus:ring-2 focus:ring-emerald-500 outline-none capitalize bg-white"
              >
                {AVAILABLE_ICONS.map((icon) => (
                  <option key={icon} value={icon}>
                    {icon}
                  </option>
                ))}
              </select>
            </div>
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Temporada de Cosecha</label>
              <select
                value={season}
                onChange={(e) => setSeason(e.target.value)}
                className="w-full text-sm px-3 py-2 border border-slate-300 rounded-xl focus:ring-2 focus:ring-emerald-500 outline-none bg-white"
              >
                <option value="Verano">Verano</option>
                <option value="Otoño">Otoño</option>
                <option value="Invierno">Invierno</option>
                <option value="Primavera">Primavera</option>
                <option value="Primavera / Verano">Primavera / Verano</option>
                <option value="Verano / Otoño">Verano / Otoño</option>
                <option value="Otoño / Invierno">Otoño / Invierno</option>
                <option value="Todo el año">Todo el año</option>
              </select>
            </div>
          </div>

          {/* Configuración Fotográfica / Imagen Representativa */}
          <div className="bg-slate-50 p-4 rounded-xl border border-slate-200/80 space-y-3">
            <div className="flex flex-wrap items-center justify-between gap-2">
              <label className="text-xs font-bold text-slate-700 uppercase tracking-wider flex items-center gap-1.5">
                <ImageIcon className="w-4 h-4 text-emerald-600" />
                <span>Fotografía de la Especie (Azure Blob / Web)</span>
              </label>

              <div className="flex items-center gap-2">
                <label className="cursor-pointer inline-flex items-center gap-1.5 px-3 py-1 bg-sky-50 hover:bg-sky-100 text-sky-700 rounded-lg text-[11px] font-bold border border-sky-200 transition">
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

                <button
                  type="button"
                  onClick={handleApplyPreset}
                  className="text-[11px] font-semibold text-emerald-700 hover:text-emerald-800 bg-emerald-100/60 hover:bg-emerald-100 px-2.5 py-1 rounded-lg transition flex items-center gap-1 cursor-pointer"
                >
                  <Sparkles className="w-3 h-3 text-emerald-600" />
                  <span>Foto Sugerida</span>
                </button>
              </div>
            </div>

            <div className="flex items-start gap-4">
              <div className="w-20 h-20 rounded-xl overflow-hidden border border-slate-200 bg-slate-200 shrink-0 relative shadow-sm">
                {imageUrl ? (
                  <img
                    src={imageUrl}
                    alt={commonName || 'Previsualización'}
                    className="w-full h-full object-cover"
                    onError={(e) => {
                      (e.target as HTMLImageElement).src = 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?auto=format&fit=crop&w=600&q=80';
                    }}
                  />
                ) : (
                  <div className="w-full h-full flex flex-col items-center justify-center text-slate-400">
                    <ImageIcon className="w-6 h-6 mb-1" />
                    <span className="text-[9px]">Sin foto</span>
                  </div>
                )}
                {imageUrl && imageUrl.includes('blob.core.windows.net') && (
                  <span className="absolute bottom-1 right-1 px-1 py-0.5 rounded text-[8px] font-bold bg-sky-600 text-white flex items-center gap-0.5 shadow">
                    <Cloud className="w-2.5 h-2.5" />
                    Azure
                  </span>
                )}
              </div>

              <div className="flex-1 space-y-1.5">
                <input
                  type="url"
                  value={imageUrl}
                  onChange={(e) => setImageUrl(e.target.value)}
                  placeholder="https://frutidexstorage.blob.core.windows.net/fd-species/... o URL web"
                  className="w-full text-xs px-3 py-2 border border-slate-300 rounded-xl focus:ring-2 focus:ring-emerald-500 outline-none bg-white font-mono"
                />
                <p className="text-[11px] text-slate-500 leading-tight">
                  Puedes subir un archivo directo a Azure Blob Storage (contenedor: <code className="text-slate-700 font-bold">fd-species</code>) o pegar una URL HTTPS externa.
                </p>
              </div>
            </div>
          </div>

          {/* Descripciones */}
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Descripción Técnica (Español)</label>
              <textarea
                rows={2}
                value={descriptionEs}
                onChange={(e) => setDescriptionEs(e.target.value)}
                placeholder="Descripción agronómica y comercial..."
                className="w-full text-xs px-3 py-2 border border-slate-300 rounded-xl focus:ring-2 focus:ring-emerald-500 outline-none"
              />
            </div>
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Technical Description (English)</label>
              <textarea
                rows={2}
                value={descriptionEn}
                onChange={(e) => setDescriptionEn(e.target.value)}
                placeholder="Agronomic and commercial overview..."
                className="w-full text-xs px-3 py-2 border border-slate-300 rounded-xl focus:ring-2 focus:ring-emerald-500 outline-none"
              />
            </div>
          </div>

          <div className="pt-4 border-t border-slate-100 flex items-center justify-end gap-3">
            <button
              type="button"
              onClick={onClose}
              className="px-4 py-2 border border-slate-300 text-slate-700 text-xs font-semibold rounded-xl hover:bg-slate-50 transition cursor-pointer"
            >
              Cancelar
            </button>
            <button
              type="submit"
              disabled={isSubmitting}
              className="px-5 py-2 bg-emerald-600 hover:bg-emerald-500 text-white text-xs font-bold rounded-xl shadow-md shadow-emerald-600/20 transition flex items-center gap-1.5 cursor-pointer disabled:opacity-50"
            >
              <Save className="w-4 h-4" />
              <span>{isSubmitting ? 'Guardando...' : 'Guardar Especie'}</span>
            </button>
          </div>
        </form>
      </div>
    </div>
  );
};
