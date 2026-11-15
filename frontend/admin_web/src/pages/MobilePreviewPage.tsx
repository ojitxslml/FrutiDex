import React, { useState, useEffect } from 'react';
import { 
  Globe2, 
  Search, 
  Sliders, 
  Sparkles
} from 'lucide-react';
import { Species, Variety } from '../types';
import { speciesApi, varietiesApi } from '../api/client';
import { fallbackSpecies, fallbackVarieties } from '../data/fallbackCatalog';

export const MobilePreviewPage: React.FC = () => {
  const [varieties, setVarieties] = useState<Variety[]>(fallbackVarieties);
  const [speciesList, setSpeciesList] = useState<Species[]>(fallbackSpecies);
  const [selectedCountry, setSelectedCountry] = useState<string>('CL');
  const [language, setLanguage] = useState<'es' | 'en'>('es');
  const [selectedVarietyId, setSelectedVarietyId] = useState<number>(fallbackVarieties[0]?.id || 1);
  const [activeTab, setActiveTab] = useState<'catalog' | 'detail'>('catalog');

  useEffect(() => {
    const fetchData = async () => {
      try {
        const [specRes, varRes] = await Promise.all([
          speciesApi.getAll(),
          varietiesApi.getAll()
        ]);
        if (specRes && specRes.length > 0) setSpeciesList(specRes);
        if (varRes && varRes.length > 0) {
          setVarieties(varRes);
          if (varRes[0]) setSelectedVarietyId(varRes[0].id);
        }
      } catch (err) {
        console.warn('Usando catálogo local para simulador móvil', err);
      }
    };

    fetchData();
  }, []);

  const selectedVariety = varieties.find(v => v.id === selectedVarietyId) || varieties[0];
  const selectedSpecies = speciesList.find(s => s.id === selectedVariety?.speciesId);

  // Harvest window for currently chosen country
  const currentWindow = selectedVariety?.harvestWindows?.find(
    w => (w.countryCode && w.countryCode.toUpperCase() === selectedCountry.toUpperCase()) ||
         (w.country && w.country.toLowerCase() === selectedCountry.toLowerCase())
  );

  return (
    <div className="space-y-6 animate-fadeIn">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-black text-slate-900 tracking-tight">
            Simulador en Vivo de la App Móvil (Flutter)
          </h1>
          <p className="text-xs text-slate-500 mt-1">
            Comprueba en tiempo real cómo los cambios de variedad, fotos y parámetros botánicos se renderizan en el dispositivo móvil del agricultor
          </p>
        </div>

        <div className="flex items-center gap-3">
          <div className="flex items-center bg-white border border-slate-200 rounded-xl p-1 shadow-sm">
            <button
              onClick={() => setLanguage('es')}
              className={`px-3 py-1 rounded-lg text-xs font-bold transition cursor-pointer ${
                language === 'es' ? 'bg-emerald-600 text-white' : 'text-slate-600 hover:text-slate-900'
              }`}
            >
              ES 🇪🇸
            </button>
            <button
              onClick={() => setLanguage('en')}
              className={`px-3 py-1 rounded-lg text-xs font-bold transition cursor-pointer ${
                language === 'en' ? 'bg-emerald-600 text-white' : 'text-slate-600 hover:text-slate-900'
              }`}
            >
              EN 🇺🇸
            </button>
          </div>
        </div>
      </div>

      {/* Main Container: Controls + Phone Mockup */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
        {/* Left Side: Controls & Variety Selector */}
        <div className="lg:col-span-5 space-y-6">
          <div className="bg-white p-6 rounded-2xl border border-slate-200/80 shadow-sm space-y-4">
            <h2 className="text-base font-bold text-slate-900 flex items-center gap-2">
              <Sliders className="w-5 h-5 text-emerald-600" />
              <span>Controles del Simulador</span>
            </h2>

            <div>
              <label className="block text-xs font-semibold text-slate-700 uppercase tracking-wider mb-1.5">
                País de Simulación
              </label>
              <select
                value={selectedCountry}
                onChange={(e) => setSelectedCountry(e.target.value)}
                className="w-full px-3 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-sm font-semibold text-slate-800 focus:outline-none focus:ring-2 focus:ring-emerald-500"
              >
                <option value="CL">Chile (CL 🇨🇱)</option>
                <option value="PE">Perú (PE 🇵🇪)</option>
                <option value="MX">México (MX 🇲🇽)</option>
                <option value="ES">España (ES 🇪🇸)</option>
                <option value="US">Estados Unidos (US 🇺🇸)</option>
                <option value="AR">Argentina (AR 🇦🇷)</option>
                <option value="BR">Brasil (BR 🇧🇷)</option>
                <option value="IT">Italia (IT 🇮🇹)</option>
                <option value="ZA">Sudáfrica (ZA 🇿🇦)</option>
              </select>
            </div>

            <div>
              <label className="block text-xs font-semibold text-slate-700 uppercase tracking-wider mb-1.5">
                Cultivar a Inspeccionar en Detalle
              </label>
              <select
                value={selectedVarietyId}
                onChange={(e) => {
                  setSelectedVarietyId(Number(e.target.value));
                  setActiveTab('detail');
                }}
                className="w-full px-3 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-sm font-semibold text-slate-800 focus:outline-none focus:ring-2 focus:ring-emerald-500"
              >
                {varieties.map(v => (
                  <option key={v.id} value={v.id}>
                    {v.name} ({speciesList.find(s => s.id === v.speciesId)?.commonName || 'Fruta'})
                  </option>
                ))}
              </select>
            </div>

            <div className="pt-2 flex gap-2">
              <button
                onClick={() => setActiveTab('catalog')}
                className={`flex-1 py-2 text-xs font-bold rounded-xl transition cursor-pointer ${
                  activeTab === 'catalog'
                    ? 'bg-emerald-600 text-white'
                    : 'bg-slate-100 text-slate-700 hover:bg-slate-200'
                }`}
              >
                Vista Catálogo
              </button>
              <button
                onClick={() => setActiveTab('detail')}
                className={`flex-1 py-2 text-xs font-bold rounded-xl transition cursor-pointer ${
                  activeTab === 'detail'
                    ? 'bg-emerald-600 text-white'
                    : 'bg-slate-100 text-slate-700 hover:bg-slate-200'
                }`}
              >
                Ficha Técnica Varietal
              </button>
            </div>
          </div>

          {/* Quick Info Box */}
          <div className="bg-gradient-to-br from-emerald-500/10 via-teal-500/5 to-slate-50 p-5 rounded-2xl border border-emerald-500/20 text-xs text-slate-600 space-y-2">
            <div className="flex items-center gap-2 font-bold text-slate-900">
              <Sparkles className="w-4 h-4 text-emerald-600" />
              <span>Sincronización Total con Flutter</span>
            </div>
            <p>
              El motor móvil de FrutiDex en Dart consume los mismos DTOs deserializados desde la API .NET 10. Si editas el °Brix, calibre o la fotografía en la pestaña de variedades, este mockup reflejará los datos exactos que recibirá el productor agrícola.
            </p>
          </div>
        </div>

        {/* Right Side: Phone Frame Mockup */}
        <div className="lg:col-span-7 flex justify-center">
          <div className="w-[360px] h-[720px] bg-slate-950 rounded-[48px] p-3 shadow-2xl ring-12 ring-slate-800/80 relative flex flex-col overflow-hidden">
            {/* Top Speaker / Dynamic Island */}
            <div className="absolute top-5 left-1/2 -translate-x-1/2 w-28 h-4 bg-black rounded-full z-30 flex items-center justify-center">
              <div className="w-2.5 h-2.5 rounded-full bg-slate-800 mr-2" />
              <div className="w-2 h-2 rounded-full bg-blue-900/40" />
            </div>

            {/* Inner Screen Container */}
            <div className="w-full h-full bg-slate-900 rounded-[38px] overflow-hidden flex flex-col text-slate-100 font-sans select-none relative pt-6">
              
              {/* App Bar */}
              <div className="px-4 py-3 bg-slate-900/90 backdrop-blur-md border-b border-slate-800 flex items-center justify-between z-20">
                <div className="flex items-center gap-2">
                  <div className="w-7 h-7 rounded-lg bg-emerald-500 flex items-center justify-center text-slate-950 font-black text-xs shadow-md">
                    F
                  </div>
                  <div>
                    <h3 className="font-extrabold text-sm tracking-tight text-white leading-none">
                      Fruti<span className="text-emerald-400">Dex</span>
                    </h3>
                    <span className="text-[10px] text-slate-400">
                      {language === 'es' ? 'Catálogo Agronómico' : 'Agronomic Catalog'}
                    </span>
                  </div>
                </div>

                <div className="flex items-center gap-1.5 bg-slate-800 px-2 py-1 rounded-full text-[10px] font-bold border border-slate-700">
                  <Globe2 className="w-3 h-3 text-emerald-400" />
                  <span>{selectedCountry}</span>
                </div>
              </div>

              {/* Screen Body */}
              <div className="flex-1 overflow-y-auto px-4 py-3 space-y-3">
                {activeTab === 'catalog' ? (
                  <>
                    {/* Search simulation */}
                    <div className="bg-slate-800/80 rounded-xl p-2.5 flex items-center gap-2 border border-slate-700/60 text-xs text-slate-400">
                      <Search className="w-3.5 h-3.5 text-slate-500" />
                      <span>{language === 'es' ? 'Buscar variedades...' : 'Search varieties...'}</span>
                    </div>

                    {/* Species pill row */}
                    <div className="flex gap-1.5 overflow-x-auto pb-1 text-[11px]">
                      <span className="px-2.5 py-1 rounded-full bg-emerald-600 text-white font-bold whitespace-nowrap">
                        {language === 'es' ? 'Todas' : 'All'}
                      </span>
                      {speciesList.slice(0, 4).map(s => (
                        <span key={s.id} className="px-2.5 py-1 rounded-full bg-slate-800 text-slate-300 font-medium whitespace-nowrap">
                          {language === 'es' ? (s.name || s.commonName) : (s.nameEn || s.commonName)}
                        </span>
                      ))}
                    </div>

                    {/* Variety Cards */}
                    <div className="space-y-2.5">
                      {varieties.slice(0, 5).map(v => {
                        const win = v.harvestWindows?.find(w => 
                          (w.countryCode && w.countryCode.toUpperCase() === selectedCountry.toUpperCase()) ||
                          (w.country && w.country.toLowerCase() === selectedCountry.toLowerCase())
                        );
                        const img = v.photoUrl || v.imageUrl || 'https://images.unsplash.com/photo-1528825871115-3581a5387919?w=400&auto=format&fit=crop&q=80';
                        const color = v.colorHex || v.hexColorSample;
                        const brix = v.brixDegrees || v.brixMin || 16;

                        return (
                          <div
                            key={v.id}
                            onClick={() => {
                              setSelectedVarietyId(v.id);
                              setActiveTab('detail');
                            }}
                            className="bg-slate-800/90 rounded-2xl overflow-hidden border border-slate-700/50 hover:border-emerald-500/50 transition cursor-pointer group"
                          >
                            <div className="h-28 w-full relative overflow-hidden bg-slate-800">
                              <img
                                src={img}
                                alt={v.name}
                                className="w-full h-full object-cover group-hover:scale-105 transition duration-300"
                              />
                              {color && (
                                <span
                                  className="absolute top-2 right-2 w-3.5 h-3.5 rounded-full border border-white/60 shadow"
                                  style={{ backgroundColor: color }}
                                />
                              )}
                              <span className="absolute bottom-2 left-2 px-2 py-0.5 rounded-md bg-slate-900/80 backdrop-blur-sm text-[10px] font-bold text-emerald-400">
                                {brix}° Brix
                              </span>
                            </div>

                            <div className="p-3">
                              <h4 className="font-bold text-sm text-white">{v.name}</h4>
                              <p className="text-[11px] text-slate-400 line-clamp-1 mt-0.5">
                                {v.description || 'Variedad de alta productividad'}
                              </p>
                              <div className="mt-2 pt-2 border-t border-slate-700/60 flex items-center justify-between text-[10px] text-slate-400">
                                <span>{v.caliber || v.caliberStandard || 'Calibre 28mm+'}</span>
                                {win ? (
                                  <span className="text-emerald-400 font-bold">
                                    {language === 'es' ? 'Sem' : 'Wk'} {win.startWeek}-{win.endWeek}
                                  </span>
                                ) : (
                                  <span className="text-slate-500 italic">
                                    {language === 'es' ? 'Sin registro' : 'No record'}
                                  </span>
                                )}
                              </div>
                            </div>
                          </div>
                        );
                      })}
                    </div>
                  </>
                ) : (
                  /* Detail View simulation */
                  selectedVariety && (
                    <div className="space-y-3">
                      <div className="relative h-44 rounded-2xl overflow-hidden border border-slate-700/60">
                        <img
                          src={selectedVariety.photoUrl || selectedVariety.imageUrl || 'https://images.unsplash.com/photo-1528825871115-3581a5387919?w=600&auto=format&fit=crop&q=80'}
                          alt={selectedVariety.name}
                          className="w-full h-full object-cover"
                        />
                        <div className="absolute inset-0 bg-gradient-to-t from-slate-950 via-transparent to-transparent" />
                        <div className="absolute bottom-3 left-3 right-3 flex items-end justify-between">
                          <div>
                            <span className="text-[10px] font-bold uppercase tracking-wider text-emerald-400">
                              {selectedSpecies?.commonName || selectedSpecies?.name}
                            </span>
                            <h3 className="text-xl font-black text-white">{selectedVariety.name}</h3>
                          </div>
                          {(selectedVariety.colorHex || selectedVariety.hexColorSample) && (
                            <span
                              className="w-5 h-5 rounded-full border-2 border-white shadow"
                              style={{ backgroundColor: selectedVariety.colorHex || selectedVariety.hexColorSample }}
                            />
                          )}
                        </div>
                      </div>

                      {/* Agronomic specs grid */}
                      <div className="grid grid-cols-2 gap-2 text-xs">
                        <div className="bg-slate-800/80 p-2.5 rounded-xl border border-slate-700/60">
                          <span className="text-[10px] text-slate-400 block font-semibold">
                            {language === 'es' ? 'SÓLIDOS SOLUBLES' : 'SOLUBLE SOLIDS'}
                          </span>
                          <span className="font-extrabold text-amber-400 text-sm">
                            {selectedVariety.brixDegrees || selectedVariety.brixMin || 17}° Brix
                          </span>
                        </div>
                        <div className="bg-slate-800/80 p-2.5 rounded-xl border border-slate-700/60">
                          <span className="text-[10px] text-slate-400 block font-semibold">
                            {language === 'es' ? 'CALIBRE EXPORT' : 'CALIBER SPEC'}
                          </span>
                          <span className="font-bold text-white text-xs truncate block">
                            {selectedVariety.caliber || selectedVariety.caliberStandard || 'Jumbo (28-30mm)'}
                          </span>
                        </div>
                      </div>

                      {/* Harvest Window in current country */}
                      <div className="bg-slate-800/80 p-3 rounded-xl border border-slate-700/60 space-y-1.5">
                        <div className="flex items-center justify-between text-xs">
                          <span className="font-bold text-slate-300">
                            {language === 'es' ? 'Cosecha en' : 'Harvest in'} {selectedCountry}
                          </span>
                          {currentWindow && (
                            <span className="text-[10px] font-bold text-emerald-400 bg-emerald-500/10 px-2 py-0.5 rounded-md border border-emerald-500/20">
                              {language === 'es' ? 'Pico Sem' : 'Peak Wk'} {currentWindow.peakWeek || 'N/D'}
                            </span>
                          )}
                        </div>
                        {currentWindow ? (
                          <div className="text-xs text-slate-300">
                            {language === 'es' ? 'Semanas' : 'Weeks'} <strong>{currentWindow.startWeek}</strong> a <strong>{currentWindow.endWeek}</strong>
                            {(currentWindow.regionName || currentWindow.region) && (
                              <span className="text-[11px] text-slate-400 block mt-0.5">
                                {language === 'es' ? 'Región:' : 'Region:'} {currentWindow.regionName || currentWindow.region}
                              </span>
                            )}
                          </div>
                        ) : (
                          <p className="text-xs text-rose-400 italic">
                            {language === 'es' 
                              ? `No hay registro de cosecha en ${selectedCountry}`
                              : `No harvest record registered for ${selectedCountry}`}
                          </p>
                        )}
                      </div>

                      {/* Description */}
                      <div className="bg-slate-800/80 p-3 rounded-xl border border-slate-700/60 text-xs text-slate-300 leading-relaxed">
                        <span className="text-[10px] text-slate-400 block font-semibold mb-1">
                          {language === 'es' ? 'DESCRIPCIÓN TÉCNICA' : 'TECHNICAL DESCRIPTION'}
                        </span>
                        {selectedVariety.description || 'Variedad ampliamente adaptada a climas templados con excelente poscosecha.'}
                      </div>

                      <button
                        onClick={() => setActiveTab('catalog')}
                        className="w-full py-2 bg-slate-800 text-xs font-semibold text-slate-400 hover:text-white rounded-xl transition cursor-pointer"
                      >
                        {language === 'es' ? '← Volver al catálogo' : '← Back to catalog'}
                      </button>
                    </div>
                  )
                )}
              </div>

              {/* Bottom Home Indicator */}
              <div className="py-2 flex justify-center">
                <div className="w-24 h-1 bg-slate-700 rounded-full" />
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};
