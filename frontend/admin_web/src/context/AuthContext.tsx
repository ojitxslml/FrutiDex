import React, { createContext, useContext, useState, useEffect } from 'react';
import { User } from '../types';
import { apiClient, checkHealth } from '../api/client';

interface AuthContextType {
  user: User | null;
  token: string | null;
  isLoading: boolean;
  isAuthenticated: boolean;
  isDemoMode: boolean;
  isLiveApiAvailable: boolean;
  login: (email: string, password: string) => Promise<boolean>;
  logout: () => void;
}

const AuthContext = createContext<AuthContextType | undefined>(undefined);

export const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [user, setUser] = useState<User | null>(null);
  const [token, setToken] = useState<string | null>(null);
  const [isLoading, setIsLoading] = useState(true);

  const [isLiveApiAvailable, setIsLiveApiAvailable] = useState(false);

  useEffect(() => {
    const initAuth = async () => {
      const live = await checkHealth();
      setIsLiveApiAvailable(live);

      const savedToken = localStorage.getItem('frutidex_token');
      localStorage.removeItem('frutidex_demo');
      if (savedToken) {
        try {
          const { data } = await apiClient.get('/auth/me');
          if (data.role !== 'Admin') throw new Error('Admin access required');
          setUser(data);
          setToken(savedToken);
        } catch {
          localStorage.removeItem('frutidex_token');
          localStorage.removeItem('frutidex_user');
        }
      }
      setIsLoading(false);
    };

    initAuth();
  }, []);

  const login = async (email: string, password: string): Promise<boolean> => {
    try {
      const response = await apiClient.post('/auth/login', { email, password });
      const data = response.data;

      if (data.role !== 'Admin' || !data.token) return false;
      const loggedUser: User = {
        id: data.id,
        email: data.email,
        displayName: data.displayName || 'Administrador FrutiDex',
        role: data.role,
        token: data.token,
      };

      setToken(data.token);
      setUser(loggedUser);
      localStorage.removeItem('frutidex_demo');

      localStorage.setItem('frutidex_token', data.token);
      localStorage.setItem('frutidex_user', JSON.stringify(loggedUser));
      return true;
    } catch {
      return false;
    }
  };

  const logout = () => {
    setUser(null);
    setToken(null);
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
        isAuthenticated: !!token,
        isDemoMode: false,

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
