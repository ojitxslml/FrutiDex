# 📱 FrutiDex Mobile — Flutter Application

> **Offline-First Horticultural Cultivar Catalog & Multi-Country Harvest Calendar**  
> Built with Flutter 3.x, Dart 3.x, Clean Architecture, BLoC/Cubit, and Drift (SQLite).

---

## 📌 Overview

**FrutiDex Mobile** is the field-ready client of the FrutiDex agricultural platform. Designed for agronomists, quality inspectors, orchard managers, and fruit exporters, it operates **100% offline-first** in rural orchards and packing plants where cellular reception is weak or nonexistent.

---

## 🌟 Key Features

1. **Hierarchical Botanical Catalog**:
   - Visual grid of **24 commercial fruit species** (Cherries, Table Grapes, Blueberries, Avocados, Apples, Citrus, Kiwis, etc.).
   - Cultivar drill-down with **66 elite varieties** featuring breeder origins, color swatches, soluble solids (°Brix), equatorial calibers, and acidity.
2. **Interactive 52-Week Harvest Timeline**:
   - Real-time calendar scrubber with active harvest detection across **19 producing countries** (331 global harvest windows).
   - Dynamic hemispheric season inversion between Northern and Southern hemispheres.
3. **Live Agro-Weather & Growing Degree Days (GDD)**:
   - Queries **Open-Meteo Agro-Weather API** (no API key required) to fetch live valley temperatures and humidity.
   - Computes accumulated GDD (base 10°C) with agronomic risk alerts (frost risk, heat stress, fair weather).
4. **Ubiquitous Bilingual Localization (ES / EN)**:
   - Dual-layer localization: UI strings via `AppStrings` and botanical data models localized in both Spanish and English with zero language leakage.
5. **Local Favorites System**:
   - One-tap cultivar bookmarking saved directly in the local Drift SQLite database for instant retrieval during field audits.

---

## 🏛️ Mobile Architecture

```
lib/
├── core/
│   ├── constants/             # AppColors, CountryData, AppStrings (Bilingual dictionaries)
│   ├── theme/                 # Clean, modern Material 3 agronomic theme
│   └── utils/                 # Visual gauge helpers & formatters
├── data/
│   ├── database/              # Drift Database (SQLite) tables & compiled seed data
│   ├── models/                # Equatable data models with JSON & Drift mappers
│   ├── repositories/          # Concrete repository implementations
│   └── services/              # AgroWeatherService (Open-Meteo API integration)
├── domain/
│   ├── entities/              # Pure immutable business models (Species, Variety, HarvestWindow)
│   └── repositories/          # Abstract contracts (ISpeciesRepository, IVarietyRepository)
└── presentation/
    ├── blocs/                 # Reactive state management (LanguageCubit, FavoritesCubit)
    ├── screens/               # Main screens (Catalog, VarietyDetail, HarvestCalendar, Favorites)
    └── widgets/               # Reusable UI components (CultivarCard, BrixGauge, WeatherChip)
```

---

## 🚀 Getting Started

### Prerequisites
- **Flutter SDK**: `>= 3.24.0`
- **Dart SDK**: `>= 3.5.0`
- Android Studio / Xcode / VS Code with Flutter extension

### Installation & Run

```bash
# 1. Install dependencies
flutter pub get

# 2. Run static analysis (guaranteed 0 issues)
flutter analyze

# 3. Run automated test suite (11 unit & widget tests)
flutter test

# 4. Launch on connected device or emulator
flutter run
```

---

## 🧪 Testing

The test suite covers:
- Bilingual localization parity and dictionary completeness (`test/unit/app_strings_test.dart`).
- 52-week calendar month mapping, flags resolution, and value equality (`test/unit/harvest_window_model_test.dart`).
- Widget smoke tests ensuring smooth boot without network dependencies (`test/widget_test.dart`).

Run tests via:
```bash
flutter test
```
# Dirección de la API

El emulador Android usa el backend local de la máquina anfitriona en el puerto 5274.
Para ejecutar la app en un teléfono físico o apuntar a otro servidor, configura la URL
HTTPS del backend, incluyendo `/api`.

```sh
flutter run --dart-define=FRUTIDEX_API_URL=https://tu-servidor.example/api
```
