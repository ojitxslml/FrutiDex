import { apiClient } from '../api/client';
import { ThemeSelector } from '../components/layout/ThemeSelector';
import { LanguageSelector } from '../components/layout/LanguageSelector';
import { useLanguage } from '../context/LanguageContext';
import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import { Sprout, Lock, Mail, ArrowRight, AlertCircle } from 'lucide-react';

export const LoginPage: React.FC = () => {
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const [mode, setMode] = useState<'login' | 'request' | 'reset'>('login');
  const [code, setCode] = useState('');
  const [notice, setNotice] = useState('');
  const changeMode = (next: typeof mode) => {
    setMode(next);
    setPassword('');
    setCode('');
    setError(null);
    setNotice('');
  };

  const { login } = useAuth();
  const { t } = useLanguage();
  const navigate = useNavigate();

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setIsLoading(true);
    setError(null);

    setNotice('');
    if (mode !== 'login') {
      try {
        if (mode === 'request') {
          await apiClient.post('/auth/forgot-password', { email }, { timeout: 30000 });
          changeMode('reset');
          setNotice(t('Si la cuenta existe, recibirás un código válido durante 20 minutos.', 'If the account exists, you will receive a code valid for 20 minutes.'));
        } else {
          await apiClient.post('/auth/reset-password', { token: code.trim(), password });
          changeMode('login');
          setNotice(t('Contraseña actualizada. Inicia sesión con tu nueva contraseña.', 'Password updated. Sign in with your new password.'));
        }
      } catch {
        setError(
          mode === 'request'
            ? t('No se pudo solicitar el código. Inténtalo más tarde.', 'Could not request the code. Please try again later.')
            : t('Revisa el código y la contraseña e inténtalo de nuevo.', 'Check the code and password and try again.')
        );
      } finally {
        setIsLoading(false);
      }
      return;
    }
    const success = await login(email, password);
    setIsLoading(false);

    if (success) {
      navigate('/');
    } else {
      setError(t('Credenciales no válidas o error de conexión con la API .NET.', 'Invalid credentials or error connecting to the .NET API.'));
    }
  };

  return (
    <div className="min-h-screen login-garden flex flex-col justify-center py-12 sm:px-6 lg:px-8">
      <div className="absolute right-4 top-4 flex items-center gap-2"><LanguageSelector /><ThemeSelector /></div>
      <div className="sm:mx-auto sm:w-full sm:max-w-md text-center">
        <div className="inline-flex items-center justify-center w-16 h-16 rounded-2xl bg-gradient-to-tr from-emerald-500 to-teal-400 shadow-xl shadow-emerald-500/20 mb-4 ring-4 ring-emerald-500/20">
          <Sprout className="w-10 h-10 text-white" />
        </div>
        <h2 className="text-3xl font-extrabold text-white tracking-tight">
          Fruti<span className="text-emerald-400">Dex</span> Admin
        </h2>
        <p className="mt-2 text-sm text-slate-300">
          {t('Acceso al catálogo de especies y variedades', 'Access to the species and variety catalog')}
        </p>
      </div>

      <div className="mt-8 sm:mx-auto sm:w-full sm:max-w-md px-4 sm:px-0">
        <div className="bg-white/95 backdrop-blur-md py-8 px-6 shadow-2xl rounded-2xl sm:px-10 border border-white/20">
          {notice && <p role="status" className="mb-4 text-sm">{notice}</p>}
          {error && (
            <div className="mb-5 p-3 rounded-xl bg-rose-50 border border-rose-200 text-rose-700 text-sm flex items-start gap-2.5">
              <AlertCircle className="w-5 h-5 flex-shrink-0 text-rose-500 mt-0.5" />
              <span>{error}</span>
            </div>
          )}

          <form className="space-y-5" onSubmit={handleSubmit}>
            {mode === 'reset' ? (
              <label className="block text-sm">{t('Código recibido por correo', 'Code received by email')}
                <input required autoComplete="one-time-code" value={code} onChange={e => setCode(e.target.value)} className="mt-2 block w-full rounded-xl border p-3" />
              </label>
            ) : <div>
              <label htmlFor="email" className="block text-xs font-semibold text-slate-700 uppercase tracking-wider mb-1">
                {t('Correo Electrónico', 'Email Address')}
              </label>
              <div className="relative rounded-xl shadow-sm">
                <div className="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none text-slate-400">
                  <Mail className="w-5 h-5" />
                </div>
                <input
                  id="email" autoComplete="username" type="email"
                  required
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  className="block w-full pl-10 pr-3 py-2.5 bg-slate-50 border border-slate-300 rounded-xl text-slate-900 placeholder-slate-400 focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:border-transparent text-sm transition"
                  placeholder="admin@frutidex.com"
                />
              </div>
            </div>}

            {mode !== 'request' && <div>
              <label htmlFor="password" className="block text-xs font-semibold text-slate-700 uppercase tracking-wider mb-1">
                {mode === 'reset'
                  ? t('Nueva contraseña (mínimo 12 caracteres)', 'New password (minimum 12 characters)')
                  : t('Contraseña', 'Password')}
              </label>
              <div className="relative rounded-xl shadow-sm">
                <div className="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none text-slate-400">
                  <Lock className="w-5 h-5" />
                </div>
                <input
                  id="password" minLength={mode === 'reset' ? 12 : undefined} autoComplete={mode === 'reset' ? 'new-password' : 'current-password'} type="password"
                  required
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  className="block w-full pl-10 pr-3 py-2.5 bg-slate-50 border border-slate-300 rounded-xl text-slate-900 placeholder-slate-400 focus:outline-none focus:ring-2 focus:ring-emerald-500 focus:border-transparent text-sm transition"
                  placeholder="••••••••"
                />
              </div>
            </div>}


            <button
              type="submit"
              disabled={isLoading}
              className="w-full flex items-center justify-center gap-2 py-3 px-4 rounded-xl text-sm font-semibold text-white bg-gradient-to-r from-emerald-600 to-teal-600 hover:from-emerald-500 hover:to-teal-500 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-emerald-500 shadow-lg shadow-emerald-600/30 transition disabled:opacity-50 cursor-pointer"
            >
              {isLoading ? (
                <div className="w-5 h-5 border-2 border-white border-t-transparent rounded-full animate-spin" />
              ) : (
                <>
                  <span>
                    {mode === 'request'
                      ? t('Enviar código', 'Send code')
                      : mode === 'reset'
                      ? t('Cambiar contraseña', 'Reset password')
                      : t('Iniciar sesión', 'Sign in')}
                  </span>
                  <ArrowRight className="w-4 h-4" />
                </>
              )}
            </button>
          </form>
          <button disabled={isLoading} className="mt-4 text-sm underline" onClick={() => changeMode(mode === 'login' ? 'request' : 'login')}>
            {mode === 'login' ? t('¿Olvidaste tu contraseña?', 'Forgot your password?') : t('Volver al inicio de sesión', 'Back to sign in')}
          </button>
          {mode === 'request' && <button disabled={isLoading} className="ml-4 text-sm underline" onClick={() => changeMode('reset')}>{t('Ya tengo un código', 'I already have a code')}</button>}
        </div>

        <div className="mt-6 text-center text-xs text-slate-400">
          {t('FrutiDex · Administración del catálogo', 'FrutiDex · Catalog Administration')}
        </div>
      </div>
    </div>
  );
};
