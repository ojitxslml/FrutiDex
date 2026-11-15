import React, { useState, useEffect } from 'react';
import { ShieldCheck, Wifi, WifiOff, Globe2 } from 'lucide-react';
import { apiClient } from '../../api/client';

export const Navbar: React.FC = () => {
  const [isBackendOnline, setIsBackendOnline] = useState<boolean | null>(null);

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
    <header className="h-16 bg-white border-b border-slate-200 px-6 flex items-center justify-between shrink-0 shadow-xs">
      <div className="flex items-center gap-3">
        <span className="text-xs font-semibold px-2.5 py-1 rounded-md bg-emerald-50 text-emerald-700 border border-emerald-200/60 flex items-center gap-1.5">
          <ShieldCheck className="w-3.5 h-3.5" />
          Modo Administrador
        </span>
        <span className="text-xs text-slate-400 font-medium hidden sm:inline">
          Gestión y configuración del catálogo global para la aplicación móvil
        </span>
      </div>

      <div className="flex items-center gap-4">
        {/* Backend API Connection Status */}
        <div 
          className={`flex items-center gap-1.5 text-xs font-medium px-2.5 py-1 rounded-full border transition-all ${
            isBackendOnline === true
              ? 'bg-emerald-50 text-emerald-700 border-emerald-200'
              : isBackendOnline === false
              ? 'bg-amber-50 text-amber-700 border-amber-200'
              : 'bg-slate-50 text-slate-500 border-slate-200'
          }`}
          title={isBackendOnline ? 'Conectado a .NET 10 API' : 'API desconectada (usando caché / fallback)'}
        >
          {isBackendOnline ? (
            <>
              <Wifi className="w-3.5 h-3.5 text-emerald-600 animate-pulse" />
              <span>API .NET Conectada (5000)</span>
            </>
          ) : isBackendOnline === false ? (
            <>
              <WifiOff className="w-3.5 h-3.5 text-amber-600" />
              <span>Modo Offline / Local</span>
            </>
          ) : (
            <span>Comprobando conexión...</span>
          )}
        </div>

        {/* Global Catalog Badge */}
        <div className="hidden md:flex items-center gap-1 text-xs text-slate-500 font-medium bg-slate-100 px-2.5 py-1 rounded-md">
          <Globe2 className="w-3.5 h-3.5 text-slate-400" />
          <span>FAO & Institutos Nacionales</span>
        </div>
      </div>
    </header>
  );
};

