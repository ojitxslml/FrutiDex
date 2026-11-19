import { useLayoutEffect, useState } from 'react';
import { SunMoon } from 'lucide-react';

const storageKey = 'frutidex_theme';
type ThemeMode = 'system' | 'light' | 'dark';

function savedTheme(): ThemeMode {
  const value = localStorage.getItem(storageKey);
  return value === 'light' || value === 'dark' ? value : 'system';
}

// Codex (OpenAI) helped save the theme and follow the system setting.
export function ThemeSelector() {
  const [mode, setMode] = useState(savedTheme);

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
        aria-label="Apariencia"
        value={mode}
        onChange={(event) => {
          const value = event.target.value as ThemeMode;
          localStorage.setItem(storageKey, value);
          setMode(value);
        }}
      >
        <option value="system">Sistema</option>
        <option value="light">Claro</option>
        <option value="dark">Oscuro</option>
      </select>
    </label>
  );
}
