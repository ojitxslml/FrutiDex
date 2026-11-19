import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { ArrowUpRight } from 'lucide-react';
import { speciesApi, varietiesApi } from '../api/client';
import { fallbackSpecies, fallbackVarieties } from '../data/fallbackCatalog';
import { catalogWeek, includesWeek } from '../data/harvest';
import { HarvestCurveChart } from '../components/dashboard/HarvestCurveChart';
import { SpeciesBreakdownChart } from '../components/dashboard/SpeciesBreakdownChart';
import { illustration } from '../data/illustrations';

// La asistencia en este diseño se acredita en la sección de autoría del README.
// Codex (OpenAI) helped redesign the atlas overview and its metrics.
export function DashboardPage() {
  const [species, setSpecies] = useState(fallbackSpecies);
  const [varieties, setVarieties] = useState(fallbackVarieties);
  useEffect(() => {
    let active = true;
    Promise.all([speciesApi.getAll(), varietiesApi.getAll()]).then(([s, v]) => {
      if (active) { setSpecies(s); setVarieties(v); }
    });
    return () => { active = false; };
  }, []);

  const windows = varieties.flatMap(v => v.harvestWindows);
  const week = catalogWeek();
  const countries = new Set(windows.map(w => w.countryCode || w.country));
  const metrics = [
    ['Especies', species.length, '/species'], ['Variedades', varieties.length, '/varieties'],
    ['Países productores', countries.size, '/calendar'], ['Ventanas de cosecha', windows.length, '/calendar'],
  ] as const;
  const curve = ['Ene','Feb','Mar','Abr','May','Jun','Jul','Ago','Sep','Oct','Nov','Dic'].map((month, index) => {
    const active = windows.filter(w => includesWeek(w, Math.round((index + 0.5) * 52 / 12)));
    return { month, hemisferioSur: active.filter(w => w.hemisphere === 1).length,
      hemisferioNorte: active.filter(w => w.hemisphere === 2).length };
  });
  const groups = species.map(s => ({name: s.commonName, varieties: varieties.filter(v => v.speciesId === s.id).length}))
    .sort((a, b) => b.varieties - a.varieties).slice(0, 8);
  const activeCount = varieties.filter(v => v.harvestWindows.some(w => includesWeek(w, week))).length;

  return <div className="field-dashboard">
    <section className="field-cover">
      <div><p className="field-date">Semana {week} de cosecha</p>
        <h1>Atlas frutal</h1>
        <p>{activeCount} variedades tienen una ventana de cosecha abierta esta semana.</p>
        <Link className="field-action" to="/calendar">Consultar calendario <ArrowUpRight size={16}/></Link>
      </div>
      <figure><img src={illustration('pomegranate')} alt="Lámina botánica de granada"/></figure>
    </section>
    <div className="field-metrics">{metrics.map(([label, value, to]) =>
      <Link to={to} key={label}><span>{label}</span><strong>{value}</strong><ArrowUpRight size={15}/></Link>)}</div>
    <section><div className="field-section"><h2>Colección botánica</h2><Link to="/images">Ver imágenes <ArrowUpRight size={15}/></Link></div>
      <div className="field-specimens">{species.filter(s => illustration(s.iconName)).slice(0, 6).map(s =>
        <figure key={s.id}><img src={illustration(s.iconName)} alt={s.commonName}/><figcaption>{s.commonName}<i>{s.scientificName}</i></figcaption></figure>)}</div>
    </section>
    <div className="grid grid-cols-1 xl:grid-cols-2 gap-5"><HarvestCurveChart data={curve}/><SpeciesBreakdownChart data={groups}/></div>
  </div>;
}
