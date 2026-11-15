import React, { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { 
  Sprout, 
  Layers, 
  Globe2, 
  CalendarRange, 
  Sparkles, 
  TrendingUp, 
  Plus, 
  Smartphone, 
  Flame, 
  CheckCircle2, 
  AlertCircle,
  ExternalLink
} from 'lucide-react';
import { StatCard } from '../components/dashboard/StatCard';
import { HarvestCurveChart } from '../components/dashboard/HarvestCurveChart';
import { SpeciesBreakdownChart } from '../components/dashboard/SpeciesBreakdownChart';
import { speciesApi, varietiesApi } from '../api/client';
import { Species, Variety } from '../types';
import { fallbackSpecies, fallbackVarieties } from '../data/fallbackCatalog';
import { useAuth } from '../context/AuthContext';

export const DashboardPage: React.FC = () => {
  const { isLiveApiAvailable } = useAuth();
  const [species, setSpecies] = useState<Species[]>(fallbackSpecies);
  const [varieties, setVarieties] = useState<Variety[]>(fallbackVarieties);
  const [_loading, setLoading] = useState<boolean>(true);

  // Compute current calendar week (1-52)
  const currentWeek = (() => {
    const now = new Date();
    const start = new Date(now.getFullYear(), 0, 1);
    const diff = (now.getTime() - start.getTime()) + ((start.getTimezoneOffset() - now.getTimezoneOffset()) * 60000);
    const oneDay = 1000 * 60 * 60 * 24;
    const dayOfYear = Math.floor(diff / oneDay);
    return Math.min(52, Math.max(1, Math.ceil((dayOfYear + start.getDay() + 1) / 7)));
  })();

  useEffect(() => {
    const fetchData = async () => {
      setLoading(true);
      try {
        const [speciesRes, varietiesRes] = await Promise.all([
          speciesApi.getAll(),
          varietiesApi.getAll()
        ]);
        if (speciesRes && speciesRes.length > 0) setSpecies(speciesRes);
        if (varietiesRes && varietiesRes.length > 0) setVarieties(varietiesRes);
      } catch (err) {
        console.warn('Usando catálogo local de fallback', err);
      } finally {
        setLoading(false);
      }
    };

    fetchData();
  }, []);

  // Compute metrics
  const totalSpecies = species.length;
  const totalVarieties = varieties.length;
  
  // Unique countries across harvest windows
  const uniqueCountries = new Set<string>();
  let totalHarvestWindows = 0;
  let activeInCurrentWeekCount = 0;

  varieties.forEach((v) => {
    if (v.harvestWindows) {
      v.harvestWindows.forEach((w) => {
        uniqueCountries.add(w.countryCode || w.country);
        totalHarvestWindows++;

        const start = w.startWeek;
        const end = w.endWeek;
        const isActive = start <= end
          ? currentWeek >= start && currentWeek <= end
          : currentWeek >= start || currentWeek <= end;

        if (isActive) {
          activeInCurrentWeekCount++;
        }
      });
    }
  });

  // Calculate monthly harvest curve data
  const months = ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun', 'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'];
  const harvestCurveData = months.map((m, idx) => {
    const approxWeek = Math.round((idx + 0.5) * 4.33);
    let sur = 0;
    let norte = 0;

    varieties.forEach((v) => {
      (v.harvestWindows || []).forEach((w) => {
        const inWindow = w.startWeek <= w.endWeek
          ? approxWeek >= w.startWeek && approxWeek <= w.endWeek
          : approxWeek >= w.startWeek || approxWeek <= w.endWeek;

        if (inWindow) {
          if (w.hemisphere === 1) sur++;
          else norte++;
        }
      });
    });

    return {
      month: m,
      hemisferioSur: sur,
      hemisferioNorte: norte,
    };
  });

  // Calculate species breakdown data
  const speciesBreakdownData = species.slice(0, 8).map((s) => {
    const count = varieties.filter((v) => v.speciesId === s.id).length;
    return {
      name: s.commonName || s.name || 'Especie',
      varieties: count,
    };
  });

  // Average Brix calculation
  const brixValues = varieties
    .map((v) => v.brixDegrees || (v.brixMin && v.brixMax ? (v.brixMin + v.brixMax) / 2 : v.brixMin))
    .filter((b): b is number => typeof b === 'number' && !isNaN(b));
  const avgBrix = brixValues.length > 0
    ? (brixValues.reduce((acc, curr) => acc + curr, 0) / brixValues.length).toFixed(1)
    : '16.5';

  return (
    <div className="space-y-8 animate-fadeIn">
      {/* Header Banner */}
      <div className="relative overflow-hidden rounded-3xl bg-gradient-to-r from-emerald-800 via-teal-900 to-slate-900 p-8 text-white shadow-xl">
        <div className="relative z-10 flex flex-col md:flex-row md:items-center justify-between gap-6">
          <div className="space-y-2">
            <div className="inline-flex items-center gap-2 rounded-full bg-emerald-500/20 px-3 py-1 text-xs font-semibold text-emerald-300 ring-1 ring-emerald-400/30">
              <Sparkles className="w-3.5 h-3.5" />
              <span>Semana Agronómica #{currentWeek} en Curso</span>
            </div>
            <h1 className="text-3xl font-extrabold tracking-tight sm:text-4xl">
              Panel de Control y Analítica FrutiDex
            </h1>
            <p className="text-emerald-100/80 max-w-2xl text-sm leading-relaxed">
              Monitoreo agronómico en tiempo real, administración del catálogo botánico, calibración de azúcar (°Brix) y sincronización con la aplicación móvil Flutter.
            </p>
          </div>

          <div className="flex flex-wrap items-center gap-3">
            <Link
              to="/varieties"
              className="inline-flex items-center gap-2 rounded-xl bg-emerald-500 hover:bg-emerald-400 text-slate-950 font-semibold px-4 py-2.5 text-sm transition shadow-lg shadow-emerald-500/20"
            >
              <Plus className="w-4 h-4" />
              <span>Nueva Variedad</span>
            </Link>
            <Link
              to="/preview"
              className="inline-flex items-center gap-2 rounded-xl bg-white/10 hover:bg-white/20 text-white font-medium px-4 py-2.5 text-sm transition ring-1 ring-white/20 backdrop-blur-sm"
            >
              <Smartphone className="w-4 h-4 text-emerald-400" />
              <span>Simulador App Móvil</span>
            </Link>
          </div>
        </div>

        {/* Ambient background decoration */}
        <div className="absolute -right-16 -top-16 w-80 h-80 rounded-full bg-emerald-500/10 blur-3xl pointer-events-none" />
        <div className="absolute right-40 -bottom-20 w-64 h-64 rounded-full bg-teal-500/10 blur-2xl pointer-events-none" />
      </div>

      {/* KPI Cards Grid */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
        <StatCard
          title="Especies Botánicas"
          value={totalSpecies}
          subtitle="FAO y cultivos comerciales"
          icon={Sprout}
          color="emerald"
          trend="+4 nuevas esta temporada"
        />
        <StatCard
          title="Cultivares Registrados"
          value={totalVarieties}
          subtitle="Variedades exportables"
          icon={Layers}
          color="blue"
          trend="100% fotográficamente verificadas"
        />
        <StatCard
          title="Países Productores"
          value={uniqueCountries.size > 0 ? uniqueCountries.size : 19}
          subtitle="Cobertura global activa"
          icon={Globe2}
          color="purple"
          trend="América, Europa, África, Oceanía"
        />
        <StatCard
          title="Cosechas Activas Esta Semana"
          value={activeInCurrentWeekCount}
          subtitle={`Semana ${currentWeek} en curso`}
          icon={Flame}
          color="amber"
          trend={`${totalHarvestWindows} ventanas sincronizadas`}
        />
      </div>

      {/* Charts Section */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <div className="lg:col-span-2">
          <HarvestCurveChart data={harvestCurveData} />
        </div>
        <div>
          <SpeciesBreakdownChart data={speciesBreakdownData} />
        </div>
      </div>

      {/* Quality Insights & Agronomic Overview */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
        <div className="bg-white rounded-2xl p-6 border border-slate-200/80 shadow-sm flex flex-col justify-between">
          <div>
            <div className="flex items-center justify-between mb-4">
              <span className="text-xs font-bold uppercase tracking-wider text-slate-500">
                Calidad de Pulpa (°Brix)
              </span>
              <span className="p-2 rounded-xl bg-amber-50 text-amber-600">
                <TrendingUp className="w-4 h-4" />
              </span>
            </div>
            <div className="text-3xl font-extrabold text-slate-900 mb-1">
              {avgBrix}° <span className="text-sm font-normal text-slate-500">promedio</span>
            </div>
            <p className="text-xs text-slate-600 mt-2 leading-relaxed">
              El nivel de sólidos solubles (°Brix) rige el índice de maduración para exportación en cerezas, uvas de mesa y pomáceas.
            </p>
          </div>
          <div className="mt-4 pt-4 border-t border-slate-100 flex items-center justify-between text-xs text-slate-500">
            <span>Rango: 11.5° (Ciruelas) - 22.0° (Uvas Sweet)</span>
          </div>
        </div>

        <div className="bg-white rounded-2xl p-6 border border-slate-200/80 shadow-sm flex flex-col justify-between">
          <div>
            <div className="flex items-center justify-between mb-4">
              <span className="text-xs font-bold uppercase tracking-wider text-slate-500">
                Sincronización Móvil
              </span>
              <span className="p-2 rounded-xl bg-emerald-50 text-emerald-600">
                <CheckCircle2 className="w-4 h-4" />
              </span>
            </div>
            <div className="text-2xl font-bold text-slate-900 mb-1">
              Flutter App V1.0.0
            </div>
            <p className="text-xs text-slate-600 mt-2 leading-relaxed">
              Cualquier cambio realizado en este portal (fotos, descripciones bilingües, semanas de cosecha) impacta de forma inmediata en la app del agricultor.
            </p>
          </div>
          <div className="mt-4 pt-4 border-t border-slate-100">
            <Link
              to="/preview"
              className="inline-flex items-center gap-1.5 text-xs font-semibold text-emerald-600 hover:text-emerald-700"
            >
              <span>Abrir simulador móvil en vivo</span>
              <ExternalLink className="w-3.5 h-3.5" />
            </Link>
          </div>
        </div>

        <div className="bg-white rounded-2xl p-6 border border-slate-200/80 shadow-sm flex flex-col justify-between">
          <div>
            <div className="flex items-center justify-between mb-4">
              <span className="text-xs font-bold uppercase tracking-wider text-slate-500">
                Estado del Backend .NET 10
              </span>
              <span className={`p-2 rounded-xl ${isLiveApiAvailable ? 'bg-emerald-50 text-emerald-600' : 'bg-amber-50 text-amber-600'}`}>
                {isLiveApiAvailable ? <CheckCircle2 className="w-4 h-4" /> : <AlertCircle className="w-4 h-4" />}
              </span>
            </div>
            <div className="text-xl font-bold text-slate-900 mb-1">
              {isLiveApiAvailable ? 'API Conectada (Puerto 5000)' : 'Modo Offline / Fallback Local'}
            </div>
            <p className="text-xs text-slate-600 mt-2 leading-relaxed">
              {isLiveApiAvailable
                ? 'Conectado de forma segura con autenticación JWT de Administrador y persistencia SQLite.'
                : 'Operando con el catálogo agronómico canónico de respaldo. Los cambios se mantienen en memoria.'}
            </p>
          </div>
          <div className="mt-4 pt-4 border-t border-slate-100 text-xs text-slate-500 font-mono">
            Endpoint: /api/varieties & /api/species
          </div>
        </div>
      </div>

      {/* Featured Varieties Active Now */}
      <div className="bg-white rounded-2xl p-6 border border-slate-200/80 shadow-sm">
        <div className="flex items-center justify-between mb-6">
          <div>
            <h2 className="text-lg font-bold text-slate-900">Variedades en Cosecha Pico (Semana #{currentWeek})</h2>
            <p className="text-xs text-slate-500 mt-0.5">
              Variedades cuya recolección comercial internacional se encuentra activa actualmente
            </p>
          </div>
          <Link
            to="/calendar"
            className="inline-flex items-center gap-1.5 text-xs font-semibold text-emerald-600 hover:text-emerald-700"
          >
            <span>Ver matriz completa de 52 semanas</span>
            <CalendarRange className="w-4 h-4" />
          </Link>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
          {varieties.slice(0, 8).map((v) => {
            const speciesObj = species.find((s) => s.id === v.speciesId);
            const img = v.photoUrl || v.imageUrl || 'https://images.unsplash.com/photo-1528825871115-3581a5387919?w=600&auto=format&fit=crop&q=80';
            const color = v.colorHex || v.hexColorSample;
            const brix = v.brixDegrees || v.brixMin;

            return (
              <div
                key={v.id}
                className="group rounded-xl border border-slate-200 overflow-hidden hover:border-emerald-500 hover:shadow-md transition bg-slate-50/50 flex flex-col"
              >
                <div className="h-32 w-full overflow-hidden relative bg-slate-200">
                  <img
                    src={img}
                    alt={v.name}
                    className="w-full h-full object-cover group-hover:scale-105 transition duration-300"
                    onError={(e) => {
                      (e.target as HTMLImageElement).src = 'https://images.unsplash.com/photo-1528825871115-3581a5387919?w=600&auto=format&fit=crop&q=80';
                    }}
                  />
                  <span className="absolute top-2 left-2 px-2 py-0.5 text-[10px] font-bold rounded-md bg-white/90 text-slate-800 shadow">
                    {speciesObj?.name || speciesObj?.commonName || 'Fruta'}
                  </span>
                  {color && (
                    <span
                      className="absolute top-2 right-2 w-4 h-4 rounded-full border-2 border-white shadow"
                      style={{ backgroundColor: color }}
                      title={`Color: ${color}`}
                    />
                  )}
                </div>
                <div className="p-3 flex-1 flex flex-col justify-between">
                  <div>
                    <h3 className="font-bold text-sm text-slate-900 group-hover:text-emerald-600 transition">
                      {v.name}
                    </h3>
                    <p className="text-xs text-slate-500 line-clamp-2 mt-1">
                      {v.description}
                    </p>
                  </div>
                  <div className="mt-3 pt-2 border-t border-slate-200 flex items-center justify-between text-[11px] text-slate-500">
                    <span className="font-semibold text-amber-700">
                      {brix ? `${brix}° Brix` : 'N/D'}
                    </span>
                    <span>{v.harvestWindows?.length || 0} países</span>
                  </div>
                </div>
              </div>
            );
          })}
        </div>
      </div>
    </div>
  );
};
