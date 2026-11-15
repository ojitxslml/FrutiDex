import React, { useState, useEffect } from 'react';
import { 
  CalendarRange, 
  Globe2, 
  Filter, 
  Sparkles, 
  Flame 
} from 'lucide-react';
import { Species, Variety } from '../types';
import { speciesApi, varietiesApi } from '../api/client';
import { fallbackSpecies, fallbackVarieties } from '../data/fallbackCatalog';

export const HarvestCalendarPage: React.FC = () => {
  const [varieties, setVarieties] = useState<Variety[]>(fallbackVarieties);
  const [speciesList, setSpeciesList] = useState<Species[]>(fallbackSpecies);
  const [selectedCountry, setSelectedCountry] = useState<string>('CL');
  const [selectedSpeciesId, setSelectedSpeciesId] = useState<string>('all');
  const [searchTerm, setSearchTerm] = useState<string>('');

  // Current calendar week (1-52)
  const currentWeek = (() => {
    const now = new Date();
    const start = new Date(now.getFullYear(), 0, 1);
    const diff = (now.getTime() - start.getTime()) + ((start.getTimezoneOffset() - now.getTimezoneOffset()) * 60000);
    const oneDay = 1000 * 60 * 60 * 24;
    const dayOfYear = Math.floor(diff / oneDay);
    return Math.min(52, Math.max(1, Math.ceil((dayOfYear + start.getDay() + 1) / 7)));
  })();

  const countryLabels: Record<string, string> = {
    CL: 'Chile 🇨🇱',
    PE: 'Perú 🇵🇪',
    MX: 'México 🇲🇽',
    ES: 'España 🇪🇸',
    US: 'Estados Unidos 🇺🇸',
    AR: 'Argentina 🇦🇷',
    BR: 'Brasil 🇧🇷',
    IT: 'Italia 🇮🇹',
    ZA: 'Sudáfrica 🇿🇦',
    FR: 'Francia 🇫🇷',
    TR: 'Turquía 🇹🇷',
    GR: 'Grecia 🇬🇷',
    MA: 'Marruecos 🇲🇦',
    EG: 'Egipto 🇪🇬',
    AU: 'Australia 🇦🇺',
    NZ: 'Nueva Zelanda 🇳🇿',
    CO: 'Colombia 🇨🇴',
    EC: 'Ecuador 🇪🇨',
    GT: 'Guatemala 🇬🇹',
  };

  useEffect(() => {
    const fetchData = async () => {
      try {
        const [specRes, varRes] = await Promise.all([
          speciesApi.getAll(),
          varietiesApi.getAll()
        ]);
        if (specRes && specRes.length > 0) setSpeciesList(specRes);
        if (varRes && varRes.length > 0) setVarieties(varRes);
      } catch (err) {
        console.warn('Usando catálogo local para calendario', err);
      }
    };

    fetchData();
  }, []);

  // Filter varieties that have a harvest window in the selected country
  const matrixItems = varieties
    .map(v => {
      const windowForCountry = (v.harvestWindows || []).find(
        w => (w.countryCode && w.countryCode.toUpperCase() === selectedCountry.toUpperCase()) ||
             (w.country && w.country.toLowerCase() === (countryLabels[selectedCountry] || selectedCountry).toLowerCase())
      );
      if (!windowForCountry) return null;
      return {
        variety: v,
        window: windowForCountry,
        species: speciesList.find(s => s.id === v.speciesId)
      };
    })
    .filter((item): item is { variety: Variety; window: any; species: Species | undefined } => {
      if (!item) return false;
      const matchesSpecies = selectedSpeciesId === 'all' || item.variety.speciesId === Number(selectedSpeciesId);
      const matchesSearch = item.variety.name.toLowerCase().includes(searchTerm.toLowerCase());
      return matchesSpecies && matchesSearch;
    });

  // Calculate country stats
  const activeNowCount = matrixItems.filter(item => {
    const { startWeek, endWeek } = item.window;
    return startWeek <= endWeek
      ? currentWeek >= startWeek && currentWeek <= endWeek
      : currentWeek >= startWeek || currentWeek <= endWeek;
  }).length;

  // Month labels for the 52 weeks (approx 4.33 weeks per month)
  const months = [
    { name: 'Ene' },
    { name: 'Feb' },
    { name: 'Mar' },
    { name: 'Abr' },
    { name: 'May' },
    { name: 'Jun' },
    { name: 'Jul' },
    { name: 'Ago' },
    { name: 'Sep' },
    { name: 'Oct' },
    { name: 'Nov' },
    { name: 'Dic' }
  ];

  return (
    <div className="space-y-6 animate-fadeIn">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-black text-slate-900 tracking-tight">
            Matriz de Cosecha Anual (52 Semanas)
          </h1>
          <p className="text-xs text-slate-500 mt-1">
            Visualización temporal de curvas fenológicas, semanas de inicio, pico y fin por país productor
          </p>
        </div>

        <div className="flex items-center gap-2 bg-emerald-50 text-emerald-800 px-3 py-1.5 rounded-xl border border-emerald-200 text-xs font-semibold">
          <Sparkles className="w-4 h-4 text-emerald-600" />
          <span>Semana Actual: #{currentWeek}</span>
        </div>
      </div>

      {/* Control Bar: Country Selector & Filters */}
      <div className="bg-white p-4 rounded-2xl border border-slate-200/80 shadow-sm flex flex-col md:flex-row items-center justify-between gap-4">
        <div className="flex flex-wrap items-center gap-3 w-full md:w-auto">
          <div className="flex items-center gap-2">
            <Globe2 className="w-4 h-4 text-emerald-600" />
            <select
              value={selectedCountry}
              onChange={(e) => setSelectedCountry(e.target.value)}
              className="px-3 py-2 bg-slate-50 border border-slate-200 rounded-xl text-xs font-bold text-slate-800 focus:outline-none focus:ring-2 focus:ring-emerald-500"
            >
              {Object.entries(countryLabels).map(([code, label]) => (
                <option key={code} value={code}>{label} ({code})</option>
              ))}
            </select>
          </div>

          <div className="flex items-center gap-2">
            <Filter className="w-4 h-4 text-slate-400" />
            <select
              value={selectedSpeciesId}
              onChange={(e) => setSelectedSpeciesId(e.target.value)}
              className="px-3 py-2 bg-slate-50 border border-slate-200 rounded-xl text-xs font-medium text-slate-700 focus:outline-none focus:ring-2 focus:ring-emerald-500"
            >
              <option value="all">Todas las Especies</option>
              {speciesList.map(s => (
                <option key={s.id} value={s.id}>{s.name || s.commonName}</option>
              ))}
            </select>
          </div>
        </div>

        <div className="flex items-center gap-3 w-full md:w-auto">
          <input
            type="text"
            placeholder="Filtrar cultivar..."
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            className="px-3 py-2 bg-slate-50 border border-slate-200 rounded-xl text-xs focus:outline-none focus:ring-2 focus:ring-emerald-500 w-full md:w-48"
          />

          <div className="flex items-center gap-2 text-xs font-medium text-slate-600 bg-slate-100 px-3 py-2 rounded-xl flex-shrink-0">
            <Flame className="w-3.5 h-3.5 text-amber-500" />
            <span>{activeNowCount} activas hoy</span>
          </div>
        </div>
      </div>

      {/* 52-Week Matrix Timeline */}
      <div className="bg-white rounded-2xl border border-slate-200/80 shadow-sm overflow-hidden p-4">
        {/* Legend */}
        <div className="flex flex-wrap items-center justify-between gap-4 mb-4 pb-3 border-b border-slate-100 text-xs text-slate-500">
          <div className="flex items-center gap-4">
            <div className="flex items-center gap-1.5">
              <div className="w-3.5 h-3.5 rounded bg-emerald-500" />
              <span>Ventana de Cosecha Regular</span>
            </div>
            <div className="flex items-center gap-1.5">
              <div className="w-3.5 h-3.5 rounded bg-amber-500 ring-2 ring-amber-300" />
              <span>Semana Pico (Peak)</span>
            </div>
            <div className="flex items-center gap-1.5">
              <div className="w-0.5 h-4 bg-rose-500" />
              <span>Semana Actual (#{currentWeek})</span>
            </div>
          </div>
          <span className="text-[11px] text-slate-400">
            Mostrando {matrixItems.length} variedades con ventana agronómica en {countryLabels[selectedCountry] || selectedCountry}
          </span>
        </div>

        {/* Calendar Header with Months and Weeks */}
        <div className="overflow-x-auto">
          <div className="min-w-[900px]">
            {/* Months row */}
            <div className="grid grid-cols-12 gap-1 mb-1 text-center text-[10px] font-bold text-slate-500 uppercase tracking-wider pl-64">
              {months.map((m, idx) => (
                <div key={idx} className="bg-slate-100/80 py-1 rounded">
                  {m.name}
                </div>
              ))}
            </div>

            {/* Weeks Tick Marks (1 to 52) */}
            <div className="grid grid-cols-52 gap-0 mb-3 text-center text-[9px] text-slate-400 font-mono pl-64 relative">
              {Array.from({ length: 52 }, (_, i) => i + 1).map(w => (
                <div
                  key={w}
                  className={`py-0.5 ${w === currentWeek ? 'bg-rose-500 text-white font-bold rounded' : ''}`}
                >
                  {w % 5 === 0 || w === 1 || w === 52 || w === currentWeek ? w : '·'}
                </div>
              ))}
            </div>

            {/* Varieties Rows */}
            <div className="space-y-2">
              {matrixItems.map((item) => {
                const { variety, window, species } = item;
                const { startWeek, endWeek, peakWeek } = window;
                const img = variety.photoUrl || variety.imageUrl || 'https://images.unsplash.com/photo-1528825871115-3581a5387919?w=100&auto=format&fit=crop&q=80';
                const color = variety.colorHex || variety.hexColorSample;

                const isWeekInWindow = (w: number) => {
                  if (startWeek <= endWeek) {
                    return w >= startWeek && w <= endWeek;
                  }
                  return w >= startWeek || w <= endWeek;
                };

                return (
                  <div
                    key={variety.id}
                    className="flex items-center hover:bg-slate-50/80 rounded-xl p-1.5 transition border border-slate-100"
                  >
                    {/* Cultivar Info */}
                    <div className="w-64 flex-shrink-0 flex items-center gap-2.5 pr-3">
                      <div className="w-8 h-8 rounded-lg overflow-hidden bg-slate-100 flex-shrink-0 relative border border-slate-200">
                        <img
                          src={img}
                          alt={variety.name}
                          className="w-full h-full object-cover"
                        />
                        {color && (
                          <span
                            className="absolute bottom-0 right-0 w-2.5 h-2.5 rounded-tl border border-white"
                            style={{ backgroundColor: color }}
                          />
                        )}
                      </div>
                      <div className="min-w-0">
                        <div className="font-semibold text-xs text-slate-900 truncate">
                          {variety.name}
                        </div>
                        <div className="flex items-center gap-1.5 text-[10px] text-slate-500">
                          <span className="text-emerald-700 font-medium">
                            {species?.name || species?.commonName || 'Fruta'}
                          </span>
                          <span>•</span>
                          <span>w{startWeek}-w{endWeek}</span>
                        </div>
                      </div>
                    </div>

                    {/* 52-Week Visual Bar */}
                    <div className="grid grid-cols-52 gap-0 flex-1 h-6 relative bg-slate-50 rounded-lg overflow-hidden border border-slate-200/60">
                      {/* Current week marker line */}
                      <div
                        className="absolute top-0 bottom-0 w-0.5 bg-rose-500 z-10"
                        style={{ left: `${((currentWeek - 0.5) / 52) * 100}%` }}
                        title={`Semana actual #${currentWeek}`}
                      />

                      {Array.from({ length: 52 }, (_, i) => i + 1).map(w => {
                        const inWindow = isWeekInWindow(w);
                        const isPeak = w === peakWeek;

                        let bgClass = 'bg-transparent';
                        if (inWindow) {
                          bgClass = isPeak
                            ? 'bg-amber-500 shadow-inner'
                            : 'bg-emerald-500/80 hover:bg-emerald-600';
                        }

                        return (
                          <div
                            key={w}
                            className={`h-full transition-all ${bgClass} border-r border-slate-100/20`}
                            title={`Semana ${w}${isPeak ? ' (PICO DE COSECHA)' : inWindow ? ' (En recolección)' : ''}`}
                          />
                        );
                      })}
                    </div>
                  </div>
                );
              })}

              {matrixItems.length === 0 && (
                <div className="py-12 text-center text-slate-400">
                  <CalendarRange className="w-8 h-8 mx-auto mb-2 text-slate-300" />
                  <p className="text-sm font-medium">
                    No hay ventanas de cosecha registradas para {countryLabels[selectedCountry] || selectedCountry}
                  </p>
                  <p className="text-xs text-slate-400 mt-1">
                    Selecciona otro país productor o añade una ventana en la pestaña de variedades.
                  </p>
                </div>
              )}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};
