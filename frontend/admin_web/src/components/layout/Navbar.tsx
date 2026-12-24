import { ThemeSelector } from './ThemeSelector';
import { LanguageSelector } from './LanguageSelector';
import React, { useState, useEffect } from 'react';
import { ShieldCheck, Wifi, WifiOff } from 'lucide-react';
import { apiClient } from '../../api/client';
import { useLanguage } from '../../context/LanguageContext';

export const Navbar: React.FC = () => {
  const [isBackendOnline, setIsBackendOnline] = useState<boolean | null>(null);
  const { t } = useLanguage();

  useEffect(() => {
    const checkBackend = async () => {
      try {
        await apiClient.get('/species', { timeout: 3000 });
        setIsBackendOnline(true);
      } catch {
        setIsBackendOnline(false);
      }
    };
    checkBackend();
    const interval = setInterval(checkBackend, 15000);
    return () => clearInterval(interval);
  }, []);

  return (
    <header className="admin-navbar h-16 bg-white border-b border-slate-200 px-3 sm:px-6 flex items-center justify-between shrink-0 shadow-xs">
      <div className="flex items-center gap-3">
        <span className="text-xs font-semibold px-2.5 py-1 rounded-md bg-emerald-50 text-emerald-700 border border-emerald-200/60 flex items-center gap-1.5">
          <ShieldCheck className="w-3.5 h-3.5" />
          {t('Modo Administrador', 'Admin Mode')}
        </span>
        <span className="text-xs text-slate-400 font-medium hidden sm:inline">
          {t('Catálogo agronómico', 'Agronomic catalog')}
        </span>
      </div>

      <div className="flex items-center gap-2 sm:gap-3">
        <LanguageSelector />
        <ThemeSelector />
        <div
          className={`flex items-center gap-1.5 text-xs font-medium px-2.5 py-1 rounded-full border transition-all ${
            isBackendOnline === true
              ? 'bg-emerald-50 text-emerald-700 border-emerald-200'
              : isBackendOnline === false
              ? 'bg-amber-50 text-amber-700 border-amber-200'
              : 'bg-slate-50 text-slate-500 border-slate-200'
          }`}
          title={
            isBackendOnline
              ? t('Conectado a .NET 10 API', 'Connected to .NET 10 API')
              : t('API desconectada (usando caché / fallback)', 'API offline (using cache / fallback)')
          }
        >
          {isBackendOnline ? (
            <>
              <Wifi className="w-3.5 h-3.5 text-emerald-600 animate-pulse" />
              <span className="hidden sm:inline">{t('API conectada', 'API connected')}</span>
            </>
          ) : isBackendOnline === false ? (
            <>
              <WifiOff className="w-3.5 h-3.5 text-amber-600" />
              <span className="hidden sm:inline">{t('Catálogo local', 'Local catalog')}</span>
            </>
          ) : (
            <span className="hidden sm:inline">{t('Comprobando conexión...', 'Checking connection...')}</span>
          )}
        </div>
      </div>
    </header>
  );
};
