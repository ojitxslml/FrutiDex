import React, { useState, useEffect } from 'react';
import { X, Save, AlertCircle, Plus, Trash2, Globe2, Upload, Loader2, Cloud } from 'lucide-react';
import { Variety, Species, HarvestWindow } from '../../types';
import { mediaApi } from '../../api/client';

interface VarietyModalProps {
  isOpen: boolean;
  onClose: () => void;
  onSave: (varietyData: Partial<Variety>) => Promise<void>;
  variety?: Variety | null;
  speciesList: Species[];
}

const COMMON_COUNTRIES = [
  { name: 'Chile', hemisphere: 1, flag: '🇨🇱' },
  { name: 'Perú', hemisphere: 1, flag: '🇵🇪' },
  { name: 'España', hemisphere: 2, flag: '🇪🇸' },
  { name: 'Estados Unidos', hemisphere: 2, flag: '🇺🇸' },
  { name: 'Argentina', hemisphere: 1, flag: '🇦🇷' },
  { name: 'México', hemisphere: 2, flag: '🇲🇽' },
  { name: 'Italia', hemisphere: 2, flag: '🇮🇹' },
  { name: 'Turquía', hemisphere: 2, flag: '🇹🇷' },
  { name: 'Sudáfrica', hemisphere: 1, flag: '🇿🇦' },
  { name: 'Australia', hemisphere: 1, flag: '🇦🇺' },
  { name: 'Nueva Zelanda', hemisphere: 1, flag: '🇳🇿' },
];

export const VarietyModal: React.FC<VarietyModalProps> = ({
  isOpen,
  onClose,
  onSave,
  variety,
  speciesList,
}) => {
  const [speciesId, setSpeciesId] = useState<number>(speciesList[0]?.id || 1);
  const [name, setName] = useState('');
  const [breederOrigin, setBreederOrigin] = useState('');
  const [descriptionEs, setDescriptionEs] = useState('');
  const [descriptionEn, setDescriptionEn] = useState('');
  const [skinColorEs, setSkinColorEs] = useState('');
  const [brixMin, setBrixMin] = useState<number>(16.0);
  const [brixMax, setBrixMax] = useState<number>(20.0);
  const [acidityLevel, setAcidityLevel] = useState<number>(6.5);
  const [caliberStandard, setCaliberStandard] = useState('28-30mm');
  const [hexColorSample, setHexColorSample] = useState('#5C061C');
  const [imageUrl, setImageUrl] = useState('');
  const [harvestWindows, setHarvestWindows] = useState<HarvestWindow[]>([]);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [isUploading, setIsUploading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    if (variety) {
      setSpeciesId(variety.speciesId || speciesList[0]?.id || 1);
      setName(variety.name || '');
      setBreederOrigin(variety.breederOrigin || '');
      setDescriptionEs(variety.description || '');
      setDescriptionEn(variety.translations?.en?.description || '');
      setSkinColorEs(variety.skinColorDescription || '');
      setBrixMin(variety.brixMin ?? 16.0);
      setBrixMax(variety.brixMax ?? 20.0);
      setAcidityLevel(variety.acidityLevel ?? 6.5);
      setCaliberStandard(variety.caliberStandard || '28-30mm');
      setHexColorSample(variety.hexColorSample || '#5C061C');
      setImageUrl(variety.imageUrl || '');
      setHarvestWindows(variety.harvestWindows ? [...variety.harvestWindows] : []);
    } else {
      setSpeciesId(speciesList[0]?.id || 1);
      setName('');
      setBreederOrigin('');
      setDescriptionEs('');
      setDescriptionEn('');
      setSkinColorEs('');
      setBrixMin(16.0);
      setBrixMax(20.0);
      setAcidityLevel(6.5);
      setCaliberStandard('28-30mm');
      setHexColorSample('#5C061C');
      setImageUrl('');
      setHarvestWindows([
        { country: 'Chile', hemisphere: 1, startWeek: 45, endWeek: 49, regionName: 'Valle Central' }
      ]);
    }
    setError(null);
  }, [variety, isOpen, speciesList]);

  if (!isOpen) return null;

  const handleAddWindow = () => {
    setHarvestWindows([
      ...harvestWindows,
      { country: 'Chile', hemisphere: 1, startWeek: 46, endWeek: 50, regionName: 'Valle Central' }
    ]);
  };

  const handleRemoveWindow = (index: number) => {
    setHarvestWindows(harvestWindows.filter((_, i) => i !== index));
  };

  const handleWindowChange = (index: number, field: keyof HarvestWindow, value: any) => {
    const updated = [...harvestWindows];
    if (field === 'country') {
      const match = COMMON_COUNTRIES.find((c) => c.name === value);
      updated[index] = {
        ...updated[index],
        country: value,
        hemisphere: match ? match.hemisphere : updated[index].hemisphere,
      };
    } else {
      updated[index] = { ...updated[index], [field]: value };
    }
    setHarvestWindows(updated);
  };

  const handleFileUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file) return;

    setIsUploading(true);
    setError(null);
    try {
      const uploadedUrl = await mediaApi.uploadVariety(file);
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
    if (!name.trim()) {
      setError('El nombre comercial de la variedad es obligatorio.');
      return;
    }

    try {
      setIsSubmitting(true);
      setError(null);
      await onSave({
        id: variety?.id,
        speciesId,
        name,
        breederOrigin,
        description: descriptionEs,
        skinColorDescription: skinColorEs,
        brixMin: Number(brixMin),
        brixMax: Number(brixMax),
        acidityLevel: Number(acidityLevel),
        caliberStandard,
        hexColorSample,
        imageUrl,
        harvestWindows,
        translations: {
          es: { description: descriptionEs, skinColorDescription: skinColorEs },
          en: { description: descriptionEn, skinColorDescription: skinColorEs }
        }
      });
      onClose();
    } catch (err: any) {
      setError(err?.response?.data?.message || err.message || 'Error al guardar la variedad.');
    } finally {
      setIsSubmitting(false);
    }
  };

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/60 backdrop-blur-xs p-4 overflow-y-auto">
      <div className="bg-white rounded-2xl shadow-2xl max-w-2xl w-full max-h-[90vh] flex flex-col overflow-hidden border border-slate-100 animate-in fade-in zoom-in-95 duration-150">
        <div className="px-6 py-4 border-b border-slate-100 flex items-center justify-between bg-slate-50 shrink-0">
          <h3 className="font-bold text-slate-800 text-lg">
            {variety ? `Editar Variedad: ${variety.name}` : 'Registrar Nueva Variedad Comercial'}
          </h3>
          <button onClick={onClose} className="text-slate-400 hover:text-slate-600 p-1 rounded-lg">
            <X className="w-5 h-5" />
          </button>
        </div>

        <form onSubmit={handleSubmit} className="p-6 overflow-y-auto space-y-5">
          {error && (
            <div className="p-3 bg-rose-50 border border-rose-200 text-rose-700 text-xs rounded-lg flex items-center gap-2">
              <AlertCircle className="w-4 h-4 shrink-0" />
              <span>{error}</span>
            </div>
          )}

          {/* Especie y Nombre */}
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Especie Frutal *</label>
              <select
                value={speciesId}
                onChange={(e) => setSpeciesId(Number(e.target.value))}
                className="w-full text-sm px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-hidden bg-white"
              >
                {speciesList.map((s) => (
                  <option key={s.id} value={s.id}>
                    {s.commonName} {s.scientificName ? `(${s.scientificName})` : ''}
                  </option>
                ))}
              </select>
            </div>
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Nombre Comercial de la Variedad *</label>
              <input
                type="text"
                required
                value={name}
                onChange={(e) => setName(e.target.value)}
                placeholder="ej. Santina, Lapins, Granny Smith..."
                className="w-full text-sm px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-hidden"
              />
            </div>
          </div>

          {/* Obtentor y Calibre */}
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Programa Obtentor / Licencia</label>
              <input
                type="text"
                value={breederOrigin}
                onChange={(e) => setBreederOrigin(e.target.value)}
                placeholder="ej. Canadá (Summerland), UC Davis..."
                className="w-full text-sm px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-hidden"
              />
            </div>
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Calibre Estándar Exportación</label>
              <input
                type="text"
                value={caliberStandard}
                onChange={(e) => setCaliberStandard(e.target.value)}
                placeholder="ej. 28-30mm, 75-80mm..."
                className="w-full text-sm px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-hidden"
              />
            </div>
          </div>

          {/* Parámetros Agronómicos (Brix y Acidez) */}
          <div className="bg-slate-50 p-4 rounded-xl border border-slate-200/80 space-y-3">
            <h4 className="text-xs font-bold text-slate-700 uppercase tracking-wider">Parámetros Agronómicos de Calidad</h4>
            <div className="grid grid-cols-3 gap-3">
              <div>
                <label className="block text-[11px] font-semibold text-slate-600 mb-1">°Brix Mínimo</label>
                <input
                  type="number"
                  step="0.5"
                  value={brixMin}
                  onChange={(e) => setBrixMin(parseFloat(e.target.value))}
                  className="w-full text-sm px-3 py-1.5 border border-slate-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-hidden bg-white"
                />
              </div>
              <div>
                <label className="block text-[11px] font-semibold text-slate-600 mb-1">°Brix Máximo</label>
                <input
                  type="number"
                  step="0.5"
                  value={brixMax}
                  onChange={(e) => setBrixMax(parseFloat(e.target.value))}
                  className="w-full text-sm px-3 py-1.5 border border-slate-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-hidden bg-white"
                />
              </div>
              <div>
                <label className="block text-[11px] font-semibold text-slate-600 mb-1">Acidez Titulable (g/L)</label>
                <input
                  type="number"
                  step="0.1"
                  value={acidityLevel}
                  onChange={(e) => setAcidityLevel(parseFloat(e.target.value))}
                  className="w-full text-sm px-3 py-1.5 border border-slate-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-hidden bg-white"
                />
              </div>
            </div>
          </div>

          {/* Color y Foto */}
          <div className="grid grid-cols-1 sm:grid-cols-3 gap-4">
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Muestra de Color (Hex)</label>
              <div className="flex items-center gap-2">
                <input
                  type="color"
                  value={hexColorSample}
                  onChange={(e) => setHexColorSample(e.target.value)}
                  className="w-10 h-9 p-0.5 rounded-lg border border-slate-300 cursor-pointer"
                />
                <input
                  type="text"
                  value={hexColorSample}
                  onChange={(e) => setHexColorSample(e.target.value)}
                  className="w-full text-sm px-3 py-1.5 border border-slate-300 rounded-lg outline-hidden font-mono"
                />
              </div>
            </div>
            <div className="sm:col-span-2">
              <label className="block text-xs font-semibold text-slate-700 mb-1">Descripción de Piel / Epidermis</label>
              <input
                type="text"
                value={skinColorEs}
                onChange={(e) => setSkinColorEs(e.target.value)}
                placeholder="ej. Rojo caoba brillante, Verde esmeralda..."
                className="w-full text-sm px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-hidden"
              />
            </div>
          </div>

          {/* Configuración Fotográfica / Imagen Representativa */}
          <div className="bg-slate-50 p-4 rounded-xl border border-slate-200/80 space-y-3">
            <div className="flex flex-wrap items-center justify-between gap-2">
              <label className="text-xs font-bold text-slate-700 uppercase tracking-wider flex items-center gap-1.5">
                <Globe2 className="w-4 h-4 text-emerald-600" />
                <span>Fotografía del Cultivar (Azure Blob / Web)</span>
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

                {speciesList.find(s => s.id === speciesId)?.imageUrl && (
                  <button
                    type="button"
                    onClick={() => {
                      const spImg = speciesList.find(s => s.id === speciesId)?.imageUrl;
                      if (spImg) setImageUrl(spImg);
                    }}
                    className="text-[11px] font-semibold text-emerald-700 hover:text-emerald-800 bg-emerald-100/60 hover:bg-emerald-100 px-2.5 py-1 rounded-lg transition cursor-pointer"
                  >
                    Usar foto especie
                  </button>
                )}
              </div>
            </div>

            <div className="flex items-start gap-4">
              <div className="w-20 h-20 rounded-xl overflow-hidden border border-slate-200 bg-slate-200 shrink-0 relative shadow-sm">
                {imageUrl ? (
                  <img
                    src={imageUrl}
                    alt={name || 'Previa'}
                    className="w-full h-full object-cover"
                    onError={(e) => {
                      (e.target as HTMLImageElement).src = 'https://images.unsplash.com/photo-1528825871115-3581a5387919?w=300&auto=format&fit=crop&q=80';
                    }}
                  />
                ) : (
                  <div className="w-full h-full flex items-center justify-center text-slate-400 text-xs">
                    Sin foto
                  </div>
                )}
                {hexColorSample && (
                  <span
                    className="absolute bottom-1 right-1 w-3.5 h-3.5 rounded-full border border-white shadow"
                    style={{ backgroundColor: hexColorSample }}
                  />
                )}
                {imageUrl && imageUrl.includes('blob.core.windows.net') && (
                  <span className="absolute top-1 left-1 px-1 py-0.5 rounded text-[8px] font-bold bg-sky-600 text-white flex items-center gap-0.5 shadow">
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
                  placeholder="https://frutidexstorage.blob.core.windows.net/fd-varieties/... o URL web"
                  className="w-full text-xs px-3 py-2 border border-slate-300 rounded-xl focus:ring-2 focus:ring-emerald-500 outline-none bg-white font-mono"
                />
                <p className="text-[11px] text-slate-500 leading-tight">
                  Sube una foto directamente a Azure Blob Storage (contenedor: <code className="text-slate-700 font-bold">fd-varieties</code>) o ingresa un enlace HTTPS.
                </p>
              </div>
            </div>
          </div>

          {/* Descripciones Bilingües */}
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Descripción y Manejo (Español)</label>
              <textarea
                rows={2}
                value={descriptionEs}
                onChange={(e) => setDescriptionEs(e.target.value)}
                placeholder="Comportamiento en poscosecha y exportación..."
                className="w-full text-sm px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-hidden"
              />
            </div>
            <div>
              <label className="block text-xs font-semibold text-slate-700 mb-1">Description & Agronomy (English)</label>
              <textarea
                rows={2}
                value={descriptionEn}
                onChange={(e) => setDescriptionEn(e.target.value)}
                placeholder="Post-harvest firmness and export market..."
                className="w-full text-sm px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-hidden"
              />
            </div>
          </div>

          {/* Ventanas de Cosecha Multinacionales */}
          <div className="bg-slate-50 p-4 rounded-xl border border-slate-200/80 space-y-3">
            <div className="flex items-center justify-between">
              <div>
                <h4 className="text-xs font-bold text-slate-700 uppercase tracking-wider flex items-center gap-1.5">
                  <Globe2 className="w-4 h-4 text-emerald-600" />
                  Ventanas de Cosecha Internacional ({harvestWindows.length})
                </h4>
                <p className="text-[11px] text-slate-500">Configura en qué semanas se cosecha esta variedad por país</p>
              </div>
              <button
                type="button"
                onClick={handleAddWindow}
                className="px-2.5 py-1 text-xs font-semibold text-emerald-700 bg-emerald-100/70 hover:bg-emerald-200/70 rounded-md flex items-center gap-1 transition-colors"
              >
                <Plus className="w-3.5 h-3.5" />
                <span>Agregar País</span>
              </button>
            </div>

            <div className="space-y-2 max-h-48 overflow-y-auto pr-1">
              {harvestWindows.map((win, idx) => (
                <div key={idx} className="bg-white p-2.5 rounded-lg border border-slate-200/80 flex items-center gap-2 text-xs">
                  <select
                    value={win.country}
                    onChange={(e) => handleWindowChange(idx, 'country', e.target.value)}
                    className="font-medium text-slate-800 bg-slate-50 border border-slate-200 rounded px-2 py-1 outline-hidden"
                  >
                    {COMMON_COUNTRIES.map((c) => (
                      <option key={c.name} value={c.name}>
                        {c.flag} {c.name}
                      </option>
                    ))}
                  </select>

                  <div className="flex items-center gap-1">
                    <span className="text-slate-400">Sem</span>
                    <input
                      type="number"
                      min={1}
                      max={52}
                      value={win.startWeek}
                      onChange={(e) => handleWindowChange(idx, 'startWeek', parseInt(e.target.value))}
                      className="w-12 text-center border border-slate-200 rounded px-1 py-1"
                    />
                    <span className="text-slate-400">-</span>
                    <input
                      type="number"
                      min={1}
                      max={52}
                      value={win.endWeek}
                      onChange={(e) => handleWindowChange(idx, 'endWeek', parseInt(e.target.value))}
                      className="w-12 text-center border border-slate-200 rounded px-1 py-1"
                    />
                  </div>

                  <input
                    type="text"
                    value={win.regionName || ''}
                    placeholder="Valle / Región (ej. Curicó, Yakima)"
                    onChange={(e) => handleWindowChange(idx, 'regionName', e.target.value)}
                    className="flex-1 border border-slate-200 rounded px-2 py-1"
                  />

                  <button
                    type="button"
                    onClick={() => handleRemoveWindow(idx)}
                    className="text-slate-400 hover:text-rose-500 p-1 rounded"
                    title="Eliminar ventana"
                  >
                    <Trash2 className="w-3.5 h-3.5" />
                  </button>
                </div>
              ))}
            </div>
          </div>

          <div className="pt-4 border-t border-slate-100 flex items-center justify-end gap-3 shrink-0">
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
              <span>{isSubmitting ? 'Guardando...' : 'Guardar Variedad'}</span>
            </button>
          </div>
        </form>
      </div>
    </div>
  );
};

