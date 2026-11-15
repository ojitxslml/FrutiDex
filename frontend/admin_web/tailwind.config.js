/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        fruti: {
          primary: '#2E7D32',
          secondary: '#81C784',
          dark: '#1B5E20',
          accent: '#FFB300',
          cherry: '#C2185B',
          grape: '#6A1B9A',
          apple: '#D32F2F',
          blueberry: '#1565C0',
          peach: '#F57C00',
        }
      }
    },
  },
  plugins: [],
}

