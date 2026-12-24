import React from 'react';
import { NavLink } from 'react-router-dom';
import {
  LayoutDashboard,
  Apple,
  Layers,
  CalendarDays,
  Smartphone,
  LogOut,
  Sprout,
  Image as ImageIcon,
} from 'lucide-react';
import { useAuth } from '../../context/AuthContext';
import { useLanguage } from '../../context/LanguageContext';

export const Sidebar: React.FC = () => {
  const { user, logout } = useAuth();
  const { t } = useLanguage();

  const navItems = [
    { to: '/', label: t('Resumen', 'Overview'), icon: LayoutDashboard },
    { to: '/species', label: t('Especies Botánicas', 'Botanical Species'), icon: Apple },
    { to: '/varieties', label: t('Cultivares y Variedades', 'Cultivars & Varieties'), icon: Layers },
    { to: '/images', label: t('Gestor de Imágenes', 'Images Manager'), icon: ImageIcon },
    { to: '/calendar', label: t('Matriz de Cosecha', 'Harvest Matrix'), icon: CalendarDays },
    { to: '/preview', label: t('Simulador App Móvil', 'Mobile Preview'), icon: Smartphone },
  ];

  return (
    <aside className="field-rail w-60 bg-slate-900 text-white flex flex-col shrink-0 shadow-xl select-none">
      <div className="rail-brand h-16 flex items-center px-6 gap-3 border-b border-slate-800 bg-slate-950/40">
        <div className="w-9 h-9 rounded-xl bg-gradient-to-tr from-emerald-600 to-green-500 flex items-center justify-center text-white shadow-md shadow-emerald-900/30">
          <Sprout className="w-5 h-5" />
        </div>
        <div>
          <h1 className="brand-title font-bold text-xl leading-tight tracking-tight text-white flex items-center gap-1.5">
            FrutiDex
          </h1>
          <p className="text-[11px] text-slate-400 font-medium">{t('Panel de Administración', 'Admin Portal')}</p>
        </div>
      </div>

      <nav className="flex-1 px-3 py-6 space-y-1.5">
        <div className="rail-section px-3 mb-2 text-[11px] font-semibold tracking-wider text-slate-400 uppercase">
          {t('Gestión Agronómica', 'Agronomic Management')}
        </div>
        {navItems.map((item) => {
          const Icon = item.icon;
          return (
            <NavLink
              key={item.to}
              title={item.label}
              to={item.to}
              className={({ isActive }) =>
                `flex items-center gap-3 px-3.5 py-2.5 rounded-lg text-sm font-medium transition-all duration-150 ${
                  isActive
                    ? 'bg-emerald-600 text-white shadow-md shadow-emerald-900/40 font-semibold'
                    : 'text-slate-300 hover:bg-slate-800/70 hover:text-white'
                }`
              }
            >
              <Icon className="w-4 h-4 shrink-0" />
              <span>{item.label}</span>
            </NavLink>
          );
        })}
        <button type="button" className="mobile-logout" onClick={logout} aria-label={t('Cerrar sesión', 'Sign out')}>
          <LogOut size={16} />
        </button>
      </nav>

      <div className="rail-account p-4 border-t border-slate-800 bg-slate-950/30">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-3 overflow-hidden">
            <div className="w-8 h-8 rounded-full bg-emerald-500/20 text-emerald-400 border border-emerald-500/30 flex items-center justify-center font-bold text-xs shrink-0">
              {user?.displayName ? user.displayName.charAt(0).toUpperCase() : 'A'}
            </div>
            <div className="overflow-hidden">
              <p className="text-xs font-semibold text-slate-200 truncate">
                {user?.displayName || t('Administrador', 'Administrator')}
              </p>
              <p className="text-[10px] text-slate-400 truncate">{user?.email || 'admin@frutidex.com'}</p>
            </div>
          </div>
          <button
            onClick={logout}
            title={t('Cerrar Sesión', 'Sign Out')}
            className="p-1.5 text-slate-400 hover:text-rose-400 hover:bg-rose-500/10 rounded-lg transition-colors"
          >
            <LogOut className="w-4 h-4" />
          </button>
        </div>
      </div>
    </aside>
  );
};
