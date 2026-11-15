import React, { createContext, useContext, useState, useEffect } from 'react';
import { User } from '../types';
import { apiClient, checkHealth } from '../api/client';

interface AuthContextType {
  user: User | null;
  token: string | null;
  isLoading: boolean;
  isAuthenticated: boolean;
  isDemoMode: boolean;
  setIsDemoMode: (isDemo: boolean) => void;
  isLiveApiAvailable: boolean;
  login: (email: string, password: string) => Promise<boolean>;
  logout: () => void;
}

const AuthContext = createContext<AuthContextType | undefined>(undefined);

export const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [user, setUser] = useState<User | null>(null);
  const [token, setToken] = useState<string | null>(null);
  const [isLoading, setIsLoading] = useState(true);
  const [isDemoMode, setIsDemoMode] = useState(false);
  const [isLiveApiAvailable, setIsLiveApiAvailable] = useState(false);

  useEffect(() => {
    const initAuth = async () => {
      // Check live API availability
      const live = await checkHealth();
      setIsLiveApiAvailable(live);

      const savedToken = localStorage.getItem('frutidex_token');
      const savedUser = localStorage.getItem('frutidex_user');
      const savedDemo = localStorage.getItem('frutidex_demo');

      if (savedDemo === 'true') {
        setIsDemoMode(true);
      }

      if (savedToken && savedUser) {
        try {
          setToken(savedToken);
          setUser(JSON.parse(savedUser));
        } catch (e) {
          console.error('Error al restaurar sesión:', e);
          localStorage.removeItem('frutidex_token');
          localStorage.removeItem('frutidex_user');
        }
      }
      setIsLoading(false);
    };

    initAuth();
  }, []);

  const handleSetDemoMode = (demo: boolean) => {
    setIsDemoMode(demo);
    if (demo) {
      localStorage.setItem('frutidex_demo', 'true');
      const demoUser: User = {
        id: 'admin-demo-id',
        email: 'admin@frutidex.com',
        displayName: 'Administrador FrutiDex (Demo)',
        role: 'Admin',
        token: 'demo-jwt-token-frutidex-2026',
      };
      setUser(demoUser);
      setToken(demoUser.token!);
    } else {
      localStorage.removeItem('frutidex_demo');
    }
  };

  const login = async (email: string, password: string): Promise<boolean> => {
    try {
      const response = await apiClient.post('/auth/login', { email, password });
      const data = response.data;

      const loggedUser: User = {
        id: data.id,
        email: data.email,
        displayName: data.displayName || 'Administrador FrutiDex',
        role: data.role || 'Admin',
        token: data.token,
      };

      setToken(data.token);
      setUser(loggedUser);
      setIsDemoMode(false);
      localStorage.removeItem('frutidex_demo');

      localStorage.setItem('frutidex_token', data.token);
      localStorage.setItem('frutidex_user', JSON.stringify(loggedUser));
      return true;
    } catch (err) {
      console.warn('Backend login fallback demo:', err);
      if (email === 'admin@frutidex.com' && password === 'Admin123!') {
        handleSetDemoMode(true);
        return true;
      }
      return false;
    }
  };

  const logout = () => {
    setUser(null);
    setToken(null);
    setIsDemoMode(false);
    localStorage.removeItem('frutidex_token');
    localStorage.removeItem('frutidex_user');
    localStorage.removeItem('frutidex_demo');
  };

  return (
    <AuthContext.Provider
      value={{
        user,
        token,
        isLoading,
        isAuthenticated: !!token || isDemoMode,
        isDemoMode,
        setIsDemoMode: handleSetDemoMode,
        isLiveApiAvailable,
        login,
        logout,
      }}
    >
      {children}
    </AuthContext.Provider>
  );
};

export const useAuth = () => {
  const context = useContext(AuthContext);
  if (!context) {
    throw new Error('useAuth must be used within an AuthProvider');
  }
  return context;
};
