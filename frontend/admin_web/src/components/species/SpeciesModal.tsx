import React, { useState, useEffect } from 'react';
import { X, Save, AlertCircle } from 'lucide-react';
import { Species } from '../../types';
import { ImagePicker, useImageSelection } from '../images/ImagePicker';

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

export const SpeciesModal: React.FC<SpeciesModalProps> = ({ isOpen, onClose, onSave, species }) => {
  const [commonName, setCommonName] = useState('');
  const [commonNameEn, setCommonNameEn] = useState('');
  const [scientificName, setScientificName] = useState('');
  const [iconName, setIconName] = useState('cherry');
  const [season, setSeason] = useState('Verano');
  const image = useImageSelection();
  const [descriptionEs, setDescriptionEs] = useState('');
  const [descriptionEn, setDescriptionEn] = useState('');
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    if (species) {
      setCommonName(species.commonName || species.name || '');
      setCommonNameEn(species.nameEn || species.translations?.en?.commonName || '');
      setScientificName(species.scientificName || '');
      const icon = species.iconName || 'cherry';
      setIconName(icon);
      setSeason(species.season || 'Verano');
      setDescriptionEs(species.description || '');
      setDescriptionEn(species.translations?.en?.description || '');
    } else {
      setCommonName('');
      setCommonNameEn('');
      setScientificName('');
      setIconName('cherry');
      setSeason('Verano');
      setDescriptionEs('');
      setDescriptionEn('');
    }
    image.reset();
    setError(null);
  }, [species, isOpen]);

  if (!isOpen) return null;

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!commonName.trim()) {
      setError('El nombre común en español es obligatorio.');
      return;
    }

    try {
      setIsSubmitting(true);
      setError(null);
      const imageUrl = await image.resolve("species");
      await onSave({
        id: species?.id,
        commonName,
        name: commonName,
        nameEn: commonNameEn || commonName,
        scientificName,
        iconName,
        season,
        imageUrl,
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
          <button onClick={onClose} disabled={isSubmitting} className="text-slate-400 hover:text-slate-600 p-1.5 rounded-lg cursor-pointer">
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
                onChange={(e) => setIconName(e.target.value)}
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

          <ImagePicker source={image.source} onChange={image.setSource}
            currentUrl={species?.imageUrl || species?.photoUrl} disabled={isSubmitting} />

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
              onClick={onClose} disabled={isSubmitting}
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
