import { Globe } from 'lucide-react';
import { AdminLang, useLanguage } from '../../context/LanguageContext';

export function LanguageSelector() {
  const { lang, setLang, t } = useLanguage();

  return (
    <label className="theme-control">
      <Globe size={16} aria-hidden="true" />
      <select
        aria-label={t('Idioma', 'Language')}
        value={lang}
        onChange={(event) => setLang(event.target.value as AdminLang)}
      >
        <option value="es">ES</option>
        <option value="en">EN</option>
      </select>
    </label>
  );
}
