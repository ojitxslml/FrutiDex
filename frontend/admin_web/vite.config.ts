import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  plugins: [react()],
  server: {
    port: 3000,
    fs: { allow: ['.', '../../data', '../frutidex_app/assets/species'] },
    proxy: {
      '/api': {
        target: 'http://localhost:5274',
        changeOrigin: true,
        secure: false,
      }
    }
  }
});
