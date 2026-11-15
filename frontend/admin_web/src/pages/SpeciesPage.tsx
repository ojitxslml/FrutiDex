import React, { useState, useEffect } from 'react';
import { 
  Sprout, 
  Search, 
  Plus, 
  Edit3, 
  Trash2, 
  Layers, 
  Filter, 
  CheckCircle2, 
  AlertCircle
} from 'lucide-react';
import { Species, Variety } from '../types';
import { speciesApi, varietiesApi, SPECIES_DEFAULT_PHOTOS } from '../api/client';
import { fallbackSpecies, fallbackVarieties } from '../data/fallbackCatalog';
import { SpeciesModal } from '../components/species/SpeciesModal';

export const SpeciesPage: React.FC = () => {
  const [speciesList, setSpeciesList] = useState<Species[]>(fallbackSpecies);
  const [varietiesList, setVarietiesList] = useState<Variety[]>(fallbackVarieties);
  const [searchTerm, setSearchTerm] = useState('');
  const [selectedSeason, setSelectedSeason] = useState('all');
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [editingSpecies, setEditingSpecies] = useState<Species | null>(null);
  const [notification, setNotification] = useState<{ type: 'success' | 'error'; message: string } | null>(null);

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
      setSpeciesList(prev => prev.filter(s => s.id !== id));
      setNotification({
        type: 'success',
        message: `Especie "${name}" removida localmente.`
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

  // Filter species
  const filteredSpecies = speciesList.filter(s => {
    const nameStr = s.commonName || s.name || '';
    const nameEnStr = s.nameEn || s.translations?.en?.commonName || '';
    const sciStr = s.scientificName || '';

    const matchesSearch = 
      nameStr.toLowerCase().includes(searchTerm.toLowerCase()) ||
      nameEnStr.toLowerCase().includes(searchTerm.toLowerCase()) ||
      sciStr.toLowerCase().includes(searchTerm.toLowerCase());

    const matchesSeason = selectedSeason === 'all' || (s.season && s.season.toLowerCase().includes(selectedSeason.toLowerCase()));

    return matchesSearch && matchesSeason;
  });

  return (
    <div className="space-y-6 animate-fadeIn">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-black text-slate-900 tracking-tight">
            Especies Botánicas
          </h1>
          <p className="text-xs text-slate-500 mt-1">
            Administración del catálogo botánico, nombres científicos y parámetros estacionales
          </p>
        </div>

        <button
          onClick={handleCreateNew}
          className="inline-flex items-center gap-2 rounded-xl bg-emerald-600 hover:bg-emerald-500 text-white font-semibold px-4 py-2.5 text-sm transition shadow-lg shadow-emerald-600/20 cursor-pointer"
        >
          <Plus className="w-4 h-4" />
          <span>Registrar Especie</span>
        </button>
      </div>

      {/* Notifications */}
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

      {/* Filter and Search Bar */}
      <div className="bg-white p-4 rounded-2xl border border-slate-200/80 shadow-sm flex flex-col md:flex-row items-center justify-between gap-4">
        <div className="relative w-full md:w-96">
          <div className="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-slate-400">
            <Search className="w-4 h-4" />
          </div>
          <input
            type="text"
            placeholder="Buscar por nombre, inglés o científico..."
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            className="w-full pl-10 pr-4 py-2 bg-slate-50 border border-slate-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:bg-white transition"
          />
        </div>

        <div className="flex items-center gap-3 w-full md:w-auto">
          <Filter className="w-4 h-4 text-slate-400" />
          <select
            value={selectedSeason}
            onChange={(e) => setSelectedSeason(e.target.value)}
            className="w-full md:w-auto px-3 py-2 bg-slate-50 border border-slate-200 rounded-xl text-xs font-medium text-slate-700 focus:outline-none focus:ring-2 focus:ring-emerald-500"
          >
            <option value="all">Todas las Estaciones</option>
            <option value="verano">Verano</option>
            <option value="otoño">Otoño</option>
            <option value="invierno">Invierno</option>
            <option value="primavera">Primavera</option>
          </select>
          <span className="text-xs text-slate-500 font-medium px-2 py-1 bg-slate-100 rounded-lg">
            {filteredSpecies.length} de {speciesList.length} especies
          </span>
        </div>
      </div>

      {/* Species Grid / Table */}
      <div className="bg-white rounded-2xl border border-slate-200/80 shadow-sm overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-left border-collapse">
            <thead>
              <tr className="bg-slate-50/80 border-b border-slate-200 text-[11px] font-bold text-slate-500 uppercase tracking-wider">
                <th className="py-3.5 px-4">Especie Botánica</th>
                <th className="py-3.5 px-4">Nombre Científico</th>
                <th className="py-3.5 px-4">Nombre Inglés</th>
                <th className="py-3.5 px-4">Temporada Típica</th>
                <th className="py-3.5 px-4 text-center">Variedades</th>
                <th className="py-3.5 px-4 text-right">Acciones</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100 text-sm">
              {filteredSpecies.map((sp) => {
                const varCount = varietiesList.filter(v => v.speciesId === sp.id).length;
                const spName = sp.commonName || sp.name || 'Especie';
                const spImage = sp.imageUrl || sp.photoUrl || SPECIES_DEFAULT_PHOTOS[(sp.iconName || '').toLowerCase()];
                return (
                  <tr key={sp.id} className="hover:bg-slate-50/80 transition group">
                    <td className="py-3 px-4">
                      <div className="flex items-center gap-3">
                        <div className="w-11 h-11 rounded-xl overflow-hidden bg-emerald-50 border border-slate-200 shadow-sm shrink-0 relative group-hover:border-emerald-500 transition">
                          {spImage ? (
                            <img
                              src={spImage}
                              alt={spName}
                              className="w-full h-full object-cover group-hover:scale-110 transition duration-300"
                              onError={(e) => {
                                (e.target as HTMLImageElement).src = 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?auto=format&fit=crop&w=600&q=80';
                              }}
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
                          {sp.description && (
                            <p className="text-xs text-slate-400 line-clamp-1 max-w-xs">
                              {sp.description}
                            </p>
                          )}
                        </div>
                      </div>
                    </td>
                    <td className="py-3 px-4 font-mono italic text-xs text-slate-600">
                      {sp.scientificName || '—'}
                    </td>
                    <td className="py-3 px-4 text-xs text-slate-600">
                      {sp.nameEn || sp.translations?.en?.commonName || '—'}
                    </td>
                    <td className="py-3 px-4">
                      <span className="inline-flex items-center px-2 py-0.5 rounded-full text-[11px] font-medium bg-emerald-50 text-emerald-700 ring-1 ring-emerald-600/20">
                        {sp.season || 'Todo el año'}
                      </span>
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
                          title="Editar especie"
                          className="p-1.5 rounded-lg text-slate-400 hover:text-emerald-600 hover:bg-emerald-50 transition cursor-pointer"
                        >
                          <Edit3 className="w-4 h-4" />
                        </button>
                        <button
                          onClick={() => handleDelete(sp.id, spName)}
                          title="Eliminar especie"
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
                  <td colSpan={6} className="py-12 text-center text-slate-400">
                    <Sprout className="w-8 h-8 mx-auto mb-2 text-slate-300" />
                    <p className="text-sm font-medium">No se encontraron especies botánicas</p>
                    <p className="text-xs text-slate-400 mt-1">Prueba con otro término de búsqueda o limpia los filtros.</p>
                  </td>
                </tr>
              )}
            </tbody>
          </table>
        </div>
      </div>

      {/* Modal */}
      <SpeciesModal
        isOpen={isModalOpen}
        species={editingSpecies}
        onClose={() => setIsModalOpen(false)}
        onSave={handleSaveModal}
      />
    </div>
  );
};
