import { CatalogPhoto } from '../components/images/CatalogPhoto';
import React, { useState, useEffect } from 'react';
import { 
  Layers, 
  Search, 
  Plus, 
  Edit3, 
  Trash2, 
  Filter, 
  CheckCircle2, 
  AlertCircle,
  Smartphone
} from 'lucide-react';
import { Species, Variety } from '../types';
import { speciesApi, varietiesApi } from '../api/client';
import { fallbackSpecies, fallbackVarieties } from '../data/fallbackCatalog';
import { VarietyModal } from '../components/varieties/VarietyModal';
import { useNavigate } from 'react-router-dom';
import { speciesDisplayName, useLanguage } from '../context/LanguageContext';

export const VarietiesPage: React.FC = () => {
  const [varieties, setVarieties] = useState<Variety[]>(fallbackVarieties);
  const [speciesList, setSpeciesList] = useState<Species[]>(fallbackSpecies);
  const [searchTerm, setSearchTerm] = useState('');
  const [selectedSpeciesId, setSelectedSpeciesId] = useState<string>('all');
  const [selectedCountry, setSelectedCountry] = useState<string>('all');
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [editingVariety, setEditingVariety] = useState<Variety | null>(null);
  const [notification, setNotification] = useState<{ type: 'success' | 'error'; message: string } | null>(null);

  const navigate = useNavigate();
  const { lang, t } = useLanguage();

  const fetchData = async () => {
    try {
      const [specRes, varRes] = await Promise.all([
        speciesApi.getAll(),
        varietiesApi.getAll()
      ]);
      if (specRes && specRes.length > 0) setSpeciesList(specRes);
      if (varRes && varRes.length > 0) setVarieties(varRes);
    } catch (err) {
      console.warn('Usando catálogo local de variedades', err);
    }
  };

  useEffect(() => {
    fetchData();
  }, []);

  const handleCreateNew = () => {
    setEditingVariety(null);
    setIsModalOpen(true);
  };

  const handleEdit = (v: Variety) => {
    setEditingVariety(v);
    setIsModalOpen(true);
  };

  const handleDelete = async (id: number, name: string) => {
    if (!confirm(`¿Estás seguro de eliminar la variedad "${name}"? Esta acción borrará también sus ventanas de cosecha asociadas.`)) {
      return;
    }

    try {
      await varietiesApi.delete(id);
      setVarieties(prev => prev.filter(v => v.id !== id));
      setNotification({
        type: 'success',
        message: `Variedad "${name}" eliminada correctamente.`
      });
      setTimeout(() => setNotification(null), 4000);
    } catch (err) {
      console.error(err);
      setNotification({
        type: 'error',
        message: 'No se pudo eliminar la variedad.'
      });
      setTimeout(() => setNotification(null), 4000);
    }
  };

  const handleSaveModal = async (varietyData: Partial<Variety>) => {
    if (editingVariety) {
      const updated = await varietiesApi.update(editingVariety.id, varietyData);
      setVarieties(prev => prev.map(v => v.id === updated.id ? updated : v));
      setNotification({
        type: 'success',
        message: `Variedad "${updated.name}" actualizada con éxito.`
      });
    } else {
      const created = await varietiesApi.create(varietyData);
      setVarieties(prev => [created, ...prev]);
      setNotification({
        type: 'success',
        message: `Nueva variedad "${created.name}" registrada con éxito.`
      });
    }
    setIsModalOpen(false);
    setTimeout(() => setNotification(null), 4000);
  };

  const allCountries = Array.from(
    new Set(
      varieties.flatMap(v => (v.harvestWindows || []).map(w => w.countryCode || w.country))
    )
  ).sort();

  const filteredVarieties = varieties.filter(v => {
    const matchesSearch = 
      v.name.toLowerCase().includes(searchTerm.toLowerCase()) ||
      (v.description && v.description.toLowerCase().includes(searchTerm.toLowerCase())) ||
      ((v.caliber || v.caliberStandard) && (v.caliber || v.caliberStandard)!.toLowerCase().includes(searchTerm.toLowerCase()));

    const matchesSpecies = selectedSpeciesId === 'all' || v.speciesId === Number(selectedSpeciesId);

    const matchesCountry = selectedCountry === 'all' || 
      (v.harvestWindows && v.harvestWindows.some(w => 
        (w.countryCode && w.countryCode.toUpperCase() === selectedCountry.toUpperCase()) ||
        (w.country && w.country.toLowerCase() === selectedCountry.toLowerCase())
      ));

    return matchesSearch && matchesSpecies && matchesCountry;
  });

  return (
    <div className="space-y-6 animate-fadeIn">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-black text-slate-900 tracking-tight">
            {t('Cultivares y Variedades Comerciales', 'Commercial Cultivars & Varieties')}
          </h1>
          <p className="text-xs text-slate-500 mt-1">
            {t('Parámetros agronómicos de pulpa, °Brix, calibre, fotografía y ventanas de recolección multinacionales', 'Agronomic parameters for °Brix, caliber, photography, and multi-country harvest windows')}
          </p>
        </div>

        <div className="flex items-center gap-3">
          <button
            onClick={() => navigate('/preview')}
            className="inline-flex items-center gap-2 rounded-xl bg-white hover:bg-slate-50 text-slate-700 font-semibold px-3.5 py-2.5 text-xs transition border border-slate-200 shadow-sm cursor-pointer"
          >
            <Smartphone className="w-4 h-4 text-emerald-600" />
            <span>{t('Simulador Móvil', 'Mobile Preview')}</span>
          </button>
          <button
            onClick={handleCreateNew}
            className="inline-flex items-center gap-2 rounded-xl bg-emerald-600 hover:bg-emerald-500 text-white font-semibold px-4 py-2.5 text-sm transition shadow-lg shadow-emerald-600/20 cursor-pointer"
          >
            <Plus className="w-4 h-4" />
            <span>{t('Registrar Variedad', 'Register Variety')}</span>
          </button>
        </div>
      </div>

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

      <div className="bg-white p-4 rounded-2xl border border-slate-200/80 shadow-sm flex flex-col md:flex-row items-center justify-between gap-4">
        <div className="relative w-full md:w-80">
          <div className="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-slate-400">
            <Search className="w-4 h-4" />
          </div>
          <input
            type="text"
            placeholder={t('Buscar variedad o calibre...', 'Search variety or caliber...')}
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            className="w-full pl-10 pr-4 py-2 bg-slate-50 border border-slate-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:bg-white transition"
          />
        </div>

        <div className="flex flex-wrap items-center gap-3 w-full md:w-auto">
          <div className="flex items-center gap-2">
            <Filter className="w-4 h-4 text-slate-400" />
            <select
              value={selectedSpeciesId}
              onChange={(e) => setSelectedSpeciesId(e.target.value)}
              className="px-3 py-2 bg-slate-50 border border-slate-200 rounded-xl text-xs font-medium text-slate-700 focus:outline-none focus:ring-2 focus:ring-emerald-500"
            >
              <option value="all">{t(`Todas las Especies (${speciesList.length})`, `All Species (${speciesList.length})`)}</option>
              {speciesList.map(s => (
                <option key={s.id} value={s.id}>{speciesDisplayName(s, lang)}</option>
              ))}
            </select>
          </div>

          <select
            value={selectedCountry}
            onChange={(e) => setSelectedCountry(e.target.value)}
            className="px-3 py-2 bg-slate-50 border border-slate-200 rounded-xl text-xs font-medium text-slate-700 focus:outline-none focus:ring-2 focus:ring-emerald-500"
          >
            <option value="all">{t(`Todos los Países (${allCountries.length})`, `All Countries (${allCountries.length})`)}</option>
            {allCountries.map(c => (
              <option key={c} value={c}>{c}</option>
            ))}
          </select>

          <span className="text-xs text-slate-500 font-medium px-2.5 py-1 bg-slate-100 rounded-lg">
            {t(`${filteredVarieties.length} cultivares`, `${filteredVarieties.length} cultivars`)}
          </span>
        </div>
      </div>

      <div className="bg-white rounded-2xl border border-slate-200/80 shadow-sm overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-left border-collapse">
            <thead>
              <tr className="bg-slate-50/80 border-b border-slate-200 text-[11px] font-bold text-slate-500 uppercase tracking-wider">
                <th className="py-3.5 px-4">{t('Cultivar / Variedad', 'Cultivar / Variety')}</th>
                <th className="py-3.5 px-4">{t('Especie', 'Species')}</th>
                <th className="py-3.5 px-4">{t('°Brix (Azúcar)', '°Brix (Sugar)')}</th>
                <th className="py-3.5 px-4">{t('Calibre', 'Caliber')}</th>
                <th className="py-3.5 px-4">{t('Ventanas Internacionales', 'International Windows')}</th>
                <th className="py-3.5 px-4 text-right">{t('Acciones', 'Actions')}</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100 text-sm">
              {filteredVarieties.map((v) => {
                const speciesObj = speciesList.find(s => s.id === v.speciesId);
                const windows = v.harvestWindows || [];
                const img = v.photoUrl || v.imageUrl;
                const color = v.colorHex || v.hexColorSample;
                const brix = v.brixDegrees || (v.brixMin && v.brixMax ? `${v.brixMin}-${v.brixMax}` : (v.brixMin || '—'));
                const caliber = v.caliber || v.caliberStandard || 'Estándar';

                return (
                  <tr key={v.id} className="hover:bg-slate-50/80 transition group">
                    <td className="py-3 px-4">
                      <div className="flex items-center gap-3">
                        <div className="w-12 h-12 rounded-xl overflow-hidden bg-slate-100 flex-shrink-0 relative border border-slate-200 shadow-sm">
                          <CatalogPhoto
                            src={img}
                            alt={v.name}
                            className="w-full h-full object-cover group-hover:scale-110 transition duration-300"
                          />
                          {color && (
                            <span
                              className="absolute bottom-1 right-1 w-3 h-3 rounded-full border border-white shadow-sm"
                              style={{ backgroundColor: color }}
                            />
                          )}
                        </div>
                        <div>
                          <div className="font-semibold text-slate-900 group-hover:text-emerald-700 transition flex items-center gap-2">
                            <span>{v.name}</span>
                            {color && (
                              <span className="text-[10px] text-slate-400 font-mono">
                                {color}
                              </span>
                            )}
                          </div>
                          <p className="text-xs text-slate-400 line-clamp-1 max-w-sm mt-0.5">
                            {v.description || t('Sin descripción agronómica', 'No agronomic description')}
                          </p>
                        </div>
                      </div>
                    </td>
                    <td className="py-3 px-4">
                      <span className="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-semibold bg-emerald-50 text-emerald-800 ring-1 ring-emerald-600/20">
                        {speciesObj ? speciesDisplayName(speciesObj, lang) : t('Fruta', 'Fruit')}
                      </span>
                    </td>
                    <td className="py-3 px-4">
                      <span className="inline-flex items-center gap-1 font-bold text-xs text-amber-700 bg-amber-50 px-2 py-0.5 rounded-md border border-amber-200">
                        {brix !== '—' ? `${brix}° Brix` : '—'}
                      </span>
                    </td>
                    <td className="py-3 px-4 text-xs font-medium text-slate-600">
                      {caliber}
                    </td>
                    <td className="py-3 px-4">
                      <div className="flex flex-wrap gap-1 max-w-xs">
                        {windows.slice(0, 4).map((w, idx) => (
                          <span
                            key={idx}
                            title={`${w.countryCode || w.country}: Sem ${w.startWeek}-${w.endWeek} (Pico: ${w.peakWeek || 'N/D'})`}
                            className="inline-flex items-center gap-1 px-1.5 py-0.5 rounded text-[10px] font-mono bg-slate-100 text-slate-700 border border-slate-200"
                          >
                            <span className="font-bold">{w.countryCode || w.country.slice(0, 2).toUpperCase()}</span>
                            <span className="text-slate-400">w{w.startWeek}-{w.endWeek}</span>
                          </span>
                        ))}
                        {windows.length > 4 && (
                          <span className="text-[10px] text-slate-400 self-center">
                            +{windows.length - 4} más
                          </span>
                        )}
                        {windows.length === 0 && (
                          <span className="text-xs text-slate-400 italic">Sin ventanas</span>
                        )}
                      </div>
                    </td>
                    <td className="py-3 px-4 text-right">
                      <div className="inline-flex items-center gap-1.5">
                        <button
                          onClick={() => handleEdit(v)}
                          title={t('Editar variedad', 'Edit variety')}
                          className="p-1.5 rounded-lg text-slate-400 hover:text-emerald-600 hover:bg-emerald-50 transition cursor-pointer"
                        >
                          <Edit3 className="w-4 h-4" />
                        </button>
                        <button
                          onClick={() => handleDelete(v.id, v.name)}
                          title={t('Eliminar variedad', 'Delete variety')}
                          className="p-1.5 rounded-lg text-slate-400 hover:text-rose-600 hover:bg-rose-50 transition cursor-pointer"
                        >
                          <Trash2 className="w-4 h-4" />
                        </button>
                      </div>
                    </td>
                  </tr>
                );
              })}
              {filteredVarieties.length === 0 && (
                <tr>
                  <td colSpan={6} className="py-12 text-center text-slate-400">
                    <Layers className="w-8 h-8 mx-auto mb-2 text-slate-300" />
                    <p className="text-sm font-medium">{t('No se encontraron variedades comerciales', 'No commercial varieties found')}</p>
                    <p className="text-xs text-slate-400 mt-1">{t('Prueba cambiando la especie o país seleccionado.', 'Try changing the selected species or country.')}</p>
                  </td>
                </tr>
              )}
            </tbody>
          </table>
        </div>
      </div>

      <VarietyModal
        isOpen={isModalOpen}
        variety={editingVariety}
        speciesList={speciesList}
        onClose={() => setIsModalOpen(false)}
        onSave={handleSaveModal}
      />
    </div>
  );
};
