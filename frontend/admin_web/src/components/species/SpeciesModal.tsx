import React, { useState, useEffect } from 'react';
import { X, Save, AlertCircle } from 'lucide-react';
import { Species } from '../../types';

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
  const [descriptionEs, setDescriptionEs] = useState('');
  const [descriptionEn, setDescriptionEn] = useState('');
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    if (species) {
      setCommonName(species.commonName || '');
      setCommonNameEn(species.translations?.en?.commonName || species.commonName || '');
      setScientificName(species.scientificName || '');
      setIconName(species.iconName || 'cherry');
      setDescriptionEs(species.description || '');
      setDescriptionEn(species.translations?.en?.description || '');
    } else {
      setCommonName('');
      setCommonNameEn('');
      setScientificName('');
      setIconName('cherry');
      setDescriptionEs('');
      setDescriptionEn('');
    }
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
      await onSave({
        id: species?.id,
        commonName,
        scientificName,
        iconName,
        description: descriptionEs,
        translations: {
          es: { commonName, description: descriptionEs },
          en: { commonName: commonNameEn || commonName, description: descriptionEn }
        }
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
      <div className="bg-white rounded-2xl shadow-2xl max-w-lg w-full overflow-hidden border border-slate-100 animate-in fade-in zoom-in-95 duration-150">
        <div className="px-6 py-4 border-b border-slate-100 flex items-center justify-between bg-slate-50">
          <h3 className="font-bold text-slate-800 text-lg">
            {species ? 'Editar Especie Frutal' : 'Nueva Especie Frutal'}
          </h3>
          <button onClick={onClose} className="text-slate-400 hover:text-slate-600 p-1 rounded-lg">
            <X className="w-5 h-5" />
          </button>
        </div>

        <form onSubmit={handleSubmit} className="p-6 space-y-4">
          {error && (
            <div className="p-3 bg-rose-50 border border-rose-200 text-rose-700 text-xs rounded-lg flex items-center gap-2">
              <AlertCircle className="w-4 h-4 shrink-0" />
              <span>{error}</span>
            </div>
          )}

          <div className="grid grid-cols-2 gap-4">
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Nombre Común (Español) *</label>
              <input
                type="text"
                required
                value={commonName}
                onChange={(e) => setCommonName(e.target.value)}
                placeholder="ej. Cereza, Manzana..."
                className="w-full text-sm px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-hidden"
              />
            </div>
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Common Name (English)</label>
              <input
                type="text"
                value={commonNameEn}
                onChange={(e) => setCommonNameEn(e.target.value)}
                placeholder="e.g. Sweet Cherry, Apple..."
                className="w-full text-sm px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-hidden"
              />
            </div>
          </div>

          <div className="grid grid-cols-2 gap-4">
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Nombre Científico</label>
              <input
                type="text"
                value={scientificName}
                onChange={(e) => setScientificName(e.target.value)}
                placeholder="ej. Prunus avium"
                className="w-full text-sm px-3 py-2 italic border border-slate-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-hidden"
              />
            </div>
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Icono / Identificador</label>
              <select
                value={iconName}
                onChange={(e) => setIconName(e.target.value)}
                className="w-full text-sm px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-hidden capitalize"
              >
                {AVAILABLE_ICONS.map((icon) => (
                  <option key={icon} value={icon}>
                    {icon}
                  </option>
                ))}
              </select>
            </div>
          </div>

          <div>
            <label className="block text-xs font-semibold text-slate-700 mb-1">Descripción Técnica (Español)</label>
            <textarea
              rows={2}
              value={descriptionEs}
              onChange={(e) => setDescriptionEs(e.target.value)}
              placeholder="Descripción agronómica y comercial..."
              className="w-full text-sm px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-hidden"
            />
          </div>

          <div>
            <label className="block text-xs font-semibold text-slate-700 mb-1">Technical Description (English)</label>
            <textarea
              rows={2}
              value={descriptionEn}
              onChange={(e) => setDescriptionEn(e.target.value)}
              placeholder="Export characteristics and commercial features..."
              className="w-full text-sm px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-hidden"
            />
          </div>

          <div className="pt-4 border-t border-slate-100 flex items-center justify-end gap-3">
            <button
              type="button"
              onClick={onClose}
              className="px-4 py-2 text-sm font-medium text-slate-600 hover:bg-slate-100 rounded-lg transition-colors"
            >
              Cancelar
            </button>
            <button
              type="submit"
              disabled={isSubmitting}
              className="px-4 py-2 text-sm font-semibold text-white bg-emerald-600 hover:bg-emerald-700 rounded-lg shadow-sm flex items-center gap-1.5 transition-colors disabled:opacity-50"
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

