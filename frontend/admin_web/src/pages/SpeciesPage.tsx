import { CatalogPhoto } from '../components/images/CatalogPhoto';
import React, { useState, useEffect } from 'react';
import { 
  Sprout, 
  Search, 
  Plus, 
  Edit3, 
  Trash2, 
  Layers, 
  CheckCircle2, 
  AlertCircle
} from 'lucide-react';
import { Species, Variety } from '../types';
import { speciesApi, varietiesApi } from '../api/client';
import { fallbackSpecies, fallbackVarieties } from '../data/fallbackCatalog';
import { SpeciesModal } from '../components/species/SpeciesModal';
import { speciesDisplayDescription, speciesDisplayName, useLanguage } from '../context/LanguageContext';

export const SpeciesPage: React.FC = () => {
  const [speciesList, setSpeciesList] = useState<Species[]>(fallbackSpecies);
  const [varietiesList, setVarietiesList] = useState<Variety[]>(fallbackVarieties);
  const [searchTerm, setSearchTerm] = useState('');
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [editingSpecies, setEditingSpecies] = useState<Species | null>(null);
  const [notification, setNotification] = useState<{ type: 'success' | 'error'; message: string } | null>(null);
  const { lang, t } = useLanguage();

  const fetchData = async () => {
    try {
      const [specRes, varRes] = await Promise.all([
        speciesApi.getAll(),
        varietiesApi.getAll()
      ]);
      if (specRes && specRes.length > 0) setSpeciesList(specRes);
      if (varRes && varRes.length > 0) setVarietiesList(varRes);
    } catch (err) {
      console.warn('Usando catálogo local de especies', err);
    }
  };

  useEffect(() => {
    fetchData();
  }, []);

  const handleCreateNew = () => {
    setEditingSpecies(null);
    setIsModalOpen(true);
  };

  const handleEdit = (species: Species) => {
    setEditingSpecies(species);
    setIsModalOpen(true);
  };

  const handleDelete = async (id: number, name: string) => {
    const varietyCount = varietiesList.filter(v => v.speciesId === id).length;
    if (varietyCount > 0) {
      if (!confirm(`La especie "${name}" tiene ${varietyCount} variedades asociadas. ¿Estás seguro de que deseas eliminarla?`)) {
        return;
      }
    } else {
      if (!confirm(`¿Estás seguro de eliminar la especie "${name}"?`)) {
        return;
      }
    }

    try {
      await speciesApi.delete(id);
      setSpeciesList(prev => prev.filter(s => s.id !== id));
      setNotification({
        type: 'success',
        message: `Especie "${name}" eliminada correctamente.`
      });
      setTimeout(() => setNotification(null), 4000);
    } catch (err) {
      console.error(err);
      setNotification({
        type: 'error',
        message: 'No se pudo eliminar la especie.'
      });
      setTimeout(() => setNotification(null), 4000);
    }
  };

  const handleSaveModal = async (speciesData: Partial<Species>) => {
    if (editingSpecies) {
      const updated = await speciesApi.update(editingSpecies.id, speciesData);
      setSpeciesList(prev => prev.map(s => s.id === updated.id ? updated : s));
      setNotification({
        type: 'success',
        message: `Especie "${updated.name || updated.commonName}" actualizada con éxito.`
      });
    } else {
      const created = await speciesApi.create(speciesData);
      setSpeciesList(prev => [created, ...prev]);
      setNotification({
        type: 'success',
        message: `Nueva especie "${created.name || created.commonName}" registrada con éxito.`
      });
    }
    setIsModalOpen(false);
    setTimeout(() => setNotification(null), 4000);
  };

  const filteredSpecies = speciesList.filter(s => {
    const nameStr = s.commonName || s.name || '';
    const nameEnStr = s.nameEn || s.translations?.en?.commonName || '';
    const sciStr = s.scientificName || '';

    const matchesSearch = 
      nameStr.toLowerCase().includes(searchTerm.toLowerCase()) ||
      nameEnStr.toLowerCase().includes(searchTerm.toLowerCase()) ||
      sciStr.toLowerCase().includes(searchTerm.toLowerCase());


    return matchesSearch;
  });

  return (
    <div className="space-y-6 animate-fadeIn">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-black text-slate-900 tracking-tight">
            {t('Especies Botánicas', 'Botanical Species')}
          </h1>
          <p className="text-xs text-slate-500 mt-1">
            {t('Administración del catálogo botánico, nombres científicos y parámetros estacionales', 'Manage the botanical catalog, scientific names, and seasonal parameters')}
          </p>
        </div>

        <button
          onClick={handleCreateNew}
          className="inline-flex items-center gap-2 rounded-xl bg-emerald-600 hover:bg-emerald-500 text-white font-semibold px-4 py-2.5 text-sm transition shadow-lg shadow-emerald-600/20 cursor-pointer"
        >
          <Plus className="w-4 h-4" />
          <span>{t('Registrar Especie', 'Register Species')}</span>
        </button>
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
        <div className="relative w-full md:w-96">
          <div className="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-slate-400">
            <Search className="w-4 h-4" />
          </div>
          <input
            type="text"
            placeholder={t('Buscar por nombre, inglés o científico...', 'Search by common, English, or scientific name...')}
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            className="w-full pl-10 pr-4 py-2 bg-slate-50 border border-slate-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:bg-white transition"
          />
        </div>

        <div className="flex items-center gap-3 w-full md:w-auto">
          <span className="text-xs text-slate-500 font-medium px-2 py-1 bg-slate-100 rounded-lg">
            {t(`${filteredSpecies.length} de ${speciesList.length} especies`, `${filteredSpecies.length} of ${speciesList.length} species`)}
          </span>
        </div>
      </div>

      <div className="bg-white rounded-2xl border border-slate-200/80 shadow-sm overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-left border-collapse">
            <thead>
              <tr className="bg-slate-50/80 border-b border-slate-200 text-[11px] font-bold text-slate-500 uppercase tracking-wider">
                <th className="py-3.5 px-4">{t('Especie Botánica', 'Botanical Species')}</th>
                <th className="py-3.5 px-4">{t('Nombre Científico', 'Scientific Name')}</th>
                <th className="py-3.5 px-4">{lang === 'en' ? 'Spanish Name' : 'Nombre Inglés'}</th>
                <th className="py-3.5 px-4 text-center">{t('Variedades', 'Varieties')}</th>
                <th className="py-3.5 px-4 text-right">{t('Acciones', 'Actions')}</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100 text-sm">
              {filteredSpecies.map((sp) => {
                const varCount = varietiesList.filter(v => v.speciesId === sp.id).length;
                const spName = speciesDisplayName(sp, lang);
                const spAltName = lang === 'en'
                  ? (sp.commonName || sp.name || '—')
                  : speciesDisplayName(sp, 'en');
                const spDesc = speciesDisplayDescription(sp, lang);
                const spImage = sp.imageUrl || sp.photoUrl;
                return (
                  <tr key={sp.id} className="hover:bg-slate-50/80 transition group">
                    <td className="py-3 px-4">
                      <div className="flex items-center gap-3">
                        <div className="w-11 h-11 rounded-xl overflow-hidden bg-emerald-50 border border-slate-200 shadow-sm shrink-0 relative group-hover:border-emerald-500 transition">
                          {spImage ? (
                            <CatalogPhoto
                              src={spImage}
                              alt={spName}
                              className="w-full h-full object-cover group-hover:scale-110 transition duration-300"
                            />
                          ) : (
                            <div className="w-full h-full flex items-center justify-center text-emerald-700 font-bold text-sm">
                              {spName.charAt(0)}
                            </div>
                          )}
                        </div>
                        <div>
                          <span className="font-semibold text-slate-900 group-hover:text-emerald-700 transition block">
                            {spName}
                          </span>
                          {spDesc && (
                            <p className="text-xs text-slate-400 line-clamp-1 max-w-xs">
                              {spDesc}
                            </p>
                          )}
                        </div>
                      </div>
                    </td>
                    <td className="py-3 px-4 font-mono italic text-xs text-slate-600">
                      {sp.scientificName || '—'}
                    </td>
                    <td className="py-3 px-4 text-xs text-slate-600">
                      {spAltName}
                    </td>
                    <td className="py-3 px-4 text-center">
                      <span className="inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full text-xs font-semibold bg-slate-100 text-slate-700">
                        <Layers className="w-3 h-3 text-slate-400" />
                        {varCount}
                      </span>
                    </td>
                    <td className="py-3 px-4 text-right">
                      <div className="inline-flex items-center gap-1.5">
                        <button
                          onClick={() => handleEdit(sp)}
                          title={t('Editar especie', 'Edit species')}
                          className="p-1.5 rounded-lg text-slate-400 hover:text-emerald-600 hover:bg-emerald-50 transition cursor-pointer"
                        >
                          <Edit3 className="w-4 h-4" />
                        </button>
                        <button
                          onClick={() => handleDelete(sp.id, spName)}
                          title={t('Eliminar especie', 'Delete species')}
                          className="p-1.5 rounded-lg text-slate-400 hover:text-rose-600 hover:bg-rose-50 transition cursor-pointer"
                        >
                          <Trash2 className="w-4 h-4" />
                        </button>
                      </div>
                    </td>
                  </tr>
                );
              })}
              {filteredSpecies.length === 0 && (
                <tr>
                  <td colSpan={5} className="py-12 text-center text-slate-400">
                    <Sprout className="w-8 h-8 mx-auto mb-2 text-slate-300" />
                    <p className="text-sm font-medium">{t('No se encontraron especies botánicas', 'No botanical species found')}</p>
                    <p className="text-xs text-slate-400 mt-1">{t('Prueba con otro término de búsqueda o limpia los filtros.', 'Try another search term or clear filters.')}</p>
                  </td>
                </tr>
              )}
            </tbody>
          </table>
        </div>
      </div>

      <SpeciesModal
        isOpen={isModalOpen}
        species={editingSpecies}
        onClose={() => setIsModalOpen(false)}
        onSave={handleSaveModal}
      />
    </div>
  );
};
