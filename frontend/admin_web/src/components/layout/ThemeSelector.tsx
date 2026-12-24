import { useLayoutEffect, useState } from 'react';
import { SunMoon } from 'lucide-react';
import { useLanguage } from '../../context/LanguageContext';

const storageKey = 'frutidex_theme';
type ThemeMode = 'system' | 'light' | 'dark';

function savedTheme(): ThemeMode {
  const value = localStorage.getItem(storageKey);
  return value === 'light' || value === 'dark' ? value : 'system';
}

// Codex (OpenAI) helped save the theme and follow the system setting.
export function ThemeSelector() {
  const [mode, setMode] = useState(savedTheme);
  const { t } = useLanguage();

  useLayoutEffect(() => {
    const preference = window.matchMedia('(prefers-color-scheme: dark)');
    const apply = () => {
      document.documentElement.dataset.theme =
        mode === 'dark' || (mode === 'system' && preference.matches) ? 'dark' : 'light';
    };
    apply();
    preference.addEventListener('change', apply);
    return () => preference.removeEventListener('change', apply);
  }, [mode]);

  return (
    <label className="theme-control">
      <SunMoon size={16} aria-hidden="true" />
      <select
        aria-label={t('Apariencia', 'Appearance')}
        value={mode}
        onChange={(event) => {
          const value = event.target.value as ThemeMode;
          localStorage.setItem(storageKey, value);
          setMode(value);
        }}
      >
        <option value="system">{t('Sistema', 'System')}</option>
        <option value="light">{t('Claro', 'Light')}</option>
        <option value="dark">{t('Oscuro', 'Dark')}</option>
      </select>
    </label>
  );
}
