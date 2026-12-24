import React from 'react';
import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom';
import { AuthProvider, useAuth } from './context/AuthContext';
import { LanguageProvider, useLanguage } from './context/LanguageContext';
import { Layout } from './components/layout/Layout';
import { LoginPage } from './pages/LoginPage';
import { SpeciesPage } from './pages/SpeciesPage';
import { VarietiesPage } from './pages/VarietiesPage';
import { ImagesPage } from './pages/ImagesPage';
import { HarvestCalendarPage } from './pages/HarvestCalendarPage';
const DashboardPage = React.lazy(async () => ({ default: (await import('./pages/DashboardPage')).DashboardPage }));
const MobilePreviewPage = React.lazy(async () => ({ default: (await import('./pages/MobilePreviewPage')).MobilePreviewPage }));

const ProtectedRoute: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const { isAuthenticated, isDemoMode, isLoading } = useAuth();

  if (isLoading) {
    return (
      <div className="min-h-screen bg-slate-900 flex items-center justify-center">
        <div className="w-8 h-8 border-3 border-emerald-500 border-t-transparent rounded-full animate-spin" />
      </div>
    );
  }

  if (!isAuthenticated && !isDemoMode) {
    return <Navigate to="/login" replace />;
  }

  return <>{children}</>;
};

const AppRoutes: React.FC = () => {
  const { t } = useLanguage();
  return (
    <AuthProvider>
      <BrowserRouter>
        <React.Suspense fallback={<p role="status">{t('Cargando catálogo…', 'Loading catalog…')}</p>}>
        <Routes>
          <Route path="/login" element={<LoginPage />} />
          
          <Route
            path="/"
            element={
              <ProtectedRoute>
                <Layout />
              </ProtectedRoute>
            }
          >
            <Route index element={<DashboardPage />} />
            <Route path="species" element={<SpeciesPage />} />
            <Route path="varieties" element={<VarietiesPage />} />
            <Route path="images" element={<ImagesPage />} />
            <Route path="calendar" element={<HarvestCalendarPage />} />
            <Route path="preview" element={<MobilePreviewPage />} />
          </Route>

          <Route path="*" element={<Navigate to="/" replace />} />
        </Routes>
        </React.Suspense>
      </BrowserRouter>
    </AuthProvider>
  );
};

export const App: React.FC = () => {
  return (
    <LanguageProvider>
      <AppRoutes />
    </LanguageProvider>
  );
};

export default App;

