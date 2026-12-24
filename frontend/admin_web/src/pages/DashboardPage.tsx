import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { ArrowUpRight } from 'lucide-react';
import { speciesApi, varietiesApi } from '../api/client';
import { fallbackSpecies, fallbackVarieties } from '../data/fallbackCatalog';
import { catalogWeek, includesWeek } from '../data/harvest';
import { HarvestCurveChart } from '../components/dashboard/HarvestCurveChart';
import { SpeciesBreakdownChart } from '../components/dashboard/SpeciesBreakdownChart';
import { illustration } from '../data/illustrations';
import { speciesDisplayName, useLanguage } from '../context/LanguageContext';

// La asistencia en este diseño se acredita en la sección de autoría del README.
// Codex (OpenAI) helped redesign the atlas overview and its metrics.
export function DashboardPage() {
  const [species, setSpecies] = useState(fallbackSpecies);
  const [varieties, setVarieties] = useState(fallbackVarieties);
  const { lang, t } = useLanguage();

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
    [t('Especies', 'Species'), species.length, '/species'],
    [t('Variedades', 'Varieties'), varieties.length, '/varieties'],
    [t('Países productores', 'Producing countries'), countries.size, '/calendar'],
    [t('Ventanas de cosecha', 'Harvest windows'), windows.length, '/calendar'],
  ] as const;
  const monthLabels = lang === 'en'
    ? ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec']
    : ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun', 'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'];
  const curve = monthLabels.map((month, index) => {
    const active = windows.filter(w => includesWeek(w, Math.round((index + 0.5) * 52 / 12)));
    return {
      month,
      hemisferioSur: active.filter(w => w.hemisphere === 1).length,
      hemisferioNorte: active.filter(w => w.hemisphere === 2).length,
    };
  });
  const groups = species
    .map(s => ({ name: speciesDisplayName(s, lang), varieties: varieties.filter(v => v.speciesId === s.id).length }))
    .sort((a, b) => b.varieties - a.varieties)
    .slice(0, 8);
  const activeCount = varieties.filter(v => v.harvestWindows.some(w => includesWeek(w, week))).length;

  return (
    <div className="field-dashboard">
      <section className="field-cover">
        <div>
          <p className="field-date">{t(`Semana ${week} de cosecha`, `Harvest Week ${week}`)}</p>
          <h1>{t('Atlas frutal', 'Fruit Atlas')}</h1>
          <p>
            {t(
              `${activeCount} variedades tienen una ventana de cosecha abierta esta semana.`,
              `${activeCount} varieties have an active harvest window this week.`
            )}
          </p>
          <Link className="field-action" to="/calendar">
            {t('Consultar calendario', 'Open calendar')} <ArrowUpRight size={16} />
          </Link>
        </div>
        <figure>
          <img src={illustration('pomegranate')} alt={t('Lámina botánica de granada', 'Botanical plate of pomegranate')} />
        </figure>
      </section>
      <div className="field-metrics">
        {metrics.map(([label, value, to]) => (
          <Link to={to} key={to + label}>
            <span>{label}</span>
            <strong>{value}</strong>
            <ArrowUpRight size={15} />
          </Link>
        ))}
      </div>
      <section>
        <div className="field-section">
          <h2>{t('Colección botánica', 'Botanical collection')}</h2>
          <Link to="/images">
            {t('Ver imágenes', 'View images')} <ArrowUpRight size={15} />
          </Link>
        </div>
        <div className="field-specimens">
          {species.filter(s => illustration(s.iconName)).slice(0, 6).map(s => {
            const label = speciesDisplayName(s, lang);
            return (
              <figure key={s.id}>
                <img src={illustration(s.iconName)} alt={label} />
                <figcaption>
                  {label}
                  <i>{s.scientificName}</i>
                </figcaption>
              </figure>
            );
          })}
        </div>
      </section>
      <div className="grid grid-cols-1 xl:grid-cols-2 gap-5">
        <HarvestCurveChart data={curve} />
        <SpeciesBreakdownChart data={groups} />
      </div>
    </div>
  );
}
