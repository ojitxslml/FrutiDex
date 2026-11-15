# 🍎 FrutiDex — Technical Fruit Variety Catalog & Multi-Country Harvest Calendar

> **Harvard CS50's Introduction to Computer Science — Final Project**  
> **Author:** ojitxslml  
> **Video Demonstration:** [Watch on YouTube](https://youtu.be/)  
> **Platform:** Flutter (Mobile Android / iOS / Desktop), React (Vite + TypeScript + Tailwind) Web Admin Portal & .NET 10 Web API  

---

## 📌 Executive Summary

**FrutiDex** is a professional, offline-first mobile application and agronomic knowledge engine designed specifically for fruit growers, agricultural engineers, export packing inspectors, and field managers. 

In commercial horticulture and the global fruit export industry, generic classifications such as *"apple"* or *"cherry"* are insufficient. Orchard decisions, harvest logistics, cold-chain protocols, and international shipping rely on precise **cultivar-level metrics**:
- **Harvest Windows**: Exact calendar weeks when a specific variety reaches physiological maturity.
- **Soluble Solids Content (°Brix)**: Commercial sugar thresholds for export acceptance.
- **Equatorial Caliber & Firmness**: Millimeter sizing classes (e.g., Jumbo, Super Jumbo, 28mm+) and flesh crunch.
- **Titratable Acidity**: Balance between citric/malic acids and sugars.
- **Breeder / License Origin**: Official variety patents and genetic programs (e.g., UC Davis, Summerland, IFG, Fall Creek).

### The Real-World Agricultural Problem

1. **Rural Connectivity Gaps**: Commercial orchards and agricultural valleys frequently have weak or nonexistent cellular reception. Traditional cloud-dependent mobile apps fail in the field.
2. **Scattered Technical Sheets**: Cultivar specifications are typically buried in disparate nursery brochures, academic PDFs, and Excel spreadsheets that are cumbersome to consult in outdoor daylight conditions.
3. **Hemispheric & International Seasons**: Global fruit trade requires crossing production windows between the Southern Hemisphere (e.g., Chile, Peru, South Africa, Australia) and the Northern Hemisphere (e.g., Spain, USA, Italy, Turkey) to manage counter-seasonal export supply.

FrutiDex solves this by offering a **100% offline-first technical variety catalog** backed by an embedded SQLite database (Drift), dynamic 52-week harvest tracking across 19 countries, live agro-weather integration via Open-Meteo, and ubiquitous English/Spanish localization.

---

## 🌟 Distinctiveness and Complexity (CS50 Requirement)

FrutiDex stands apart from typical web or mobile CRUD applications through several dimensions of engineering depth and domain specificity:

### 1. Dual-Stack Enterprise Clean Architecture
- **Frontend**: Built with **Flutter 3.x** following strict Uncle Bob's **Clean Architecture** (Domain, Data, Presentation layers), decoupling state through the **BLoC (Business Logic Component)** pattern (`flutter_bloc`), and utilizing **Drift** (type-safe SQLite) for embedded, zero-latency local querying.
- **Backend**: Built with **.NET 10 Core (C#)** adhering to Clean Architecture principles across four decoupled projects: `FrutiDex.Domain`, `FrutiDex.Application`, `FrutiDex.Infrastructure`, and `FrutiDex.Api`. It provides Entity Framework Core persistence, FluentValidation, REST endpoints, and automated seeder pipelines.

### 2. True Offline-First Architecture with Seed Pipeline
Field workers cannot wait for network round-trips. FrutiDex ships with an embedded, canonical agronomic catalog containing **24 commercial fruit species**, **66 elite cultivars**, and **331 global harvest windows** across 19 agricultural nations. A custom Python automated pipeline (`scripts/generate_full_catalog.py`) compiles and synchronizes raw agronomic data into both `.json` artifacts and Dart source code at compile time.

### 3. Real-Time Agro-Weather & Growing Degree Day (GDD) Calculation
When connected, FrutiDex queries the **Open-Meteo Agro-Weather API** to fetch real-time valley-level temperatures, dew points, and humidity. It computes accumulated **Growing Degree Days (GDD base 10°C)** and alerts growers to frost risk and heat stress in premier valleys (e.g., Valle de Curicó, Yakima Valley, San Joaquin, Valle del Ebro).

### 4. Ubiquitous Bilingual Localization
Rather than relying on basic string tables, FrutiDex implements a dual-layer localization engine:
- **UI Localization**: Dynamic language switcher (`LanguageCubit`) accessible across every screen with zero language leakage.
- **Data-Level Localization**: The botanical and cultivar models themselves store localized names, sensory descriptions, and skin color palettes in both Spanish and English.

### 5. Curated & Visually Audited Horticultural Assets
Every single cultivar in the catalog is paired with an authentic, verified high-resolution photograph reflecting actual fruit anatomy, skin bloom, and equatorial coloration (avoiding generic or mismatched stock photos).

---

## 📱 Application Modules & Features

```
┌─────────────────────────────────────────────────────────────┐
│                          FrutiDex                           │
├─────────────────┬─────────────────────┬─────────────────────┤
│  📖 Catálogo    │   📅 Cosecha        │   ⭐ Favoritos      │
│  (Catalog)      │   (Harvest)         │   (Favorites)       │
├─────────────────┴─────────────────────┴─────────────────────┤
│ • Hierarchical Species -> Variety drill-down                │
│ • Technical Agronomic Sheets (°Brix, Caliber, Acidity)      │
│ • Interactive 52-Week Timeline & Country Harvest Filter     │
│ • Live Agro-Weather & GDD via Open-Meteo                    │
│ • Ubiquitous ES / EN Language Switcher                      │
│ • 100% Offline-First Drift (SQLite) Persistence             │
└─────────────────────────────────────────────────────────────┘
```

### 1. Hierarchical Species & Variety Catalog
- **Species Overview**: Visual grid of 24 fruit species (Cherries, Table Grapes, Blueberries, Avocados, Apples, Peaches, Citrus, Kiwis, Figs, Olives, Nuts, etc.) displaying variety counters and botanical taxonomy.
- **Variety Browser**: Dedicated variety lists per species featuring breeder attribution, standard equatorial caliber badges, and sweetness indicators.

### 2. Comprehensive Cultivar Technical Sheet
- **Agronomic Gauges**: Visual range indicators for Soluble Solids (°Brix), equatorial caliber (mm), and titratable acidity (g/L).
- **Physical Attributes**: Hexadecimal color swatch matching actual fruit skin, with bilingual descriptions.
- **International Harvest Cards**: Comparative view of all countries where the cultivar is commercially grown, indicating active weeks and harvest valleys.
- **Agro-Weather Integration**: Real-time valley climate cards with thermal metrics and frost alerts.

### 3. Interactive Harvest Calendar (*"¿Qué se cosecha hoy?"*)
- **52-Week Scrubber**: Slider allowing agronomists to simulate any week of the year and immediately identify active harvest varieties.
- **Active Producer Country Selector**: Filters by producing nations with live commercial varieties (Chile, Peru, Spain, USA, Argentina, Mexico, Italy, etc.) or broader FAO territories.
- **Hemisphere Awareness**: Automatic seasonal inversion between Northern and Southern hemisphere crop cycles.

### 4. Local Favorites System
- One-tap bookmarking stored directly in the local Drift SQLite database for instant retrieval during field inspections, working fully without authentication or internet access.

---

## 🏛️ Architecture & Tech Stack

### Mobile Frontend (`frontend/frutidex_app/`)
| Component | Technology | Rationale |
| :--- | :--- | :--- |
| **Framework** | Flutter 3.x (Dart 3.x) | Cross-platform native compilation, 60 FPS UI |
| **Architecture** | Clean Architecture | Separation of Domain, Data, and Presentation |
| **State Management** | `flutter_bloc` / Cubit | Predictable, reactive, and easily testable state |
| **Local Database** | Drift (SQLite) | Type-safe, high-performance offline SQL storage |
| **Networking** | `http` | Lightweight HTTP client for weather and API sync |
| **Typography** | Native platform fonts | Eliminates network font blocking for immediate startup |

### Web Administration Portal (`frontend/admin_web/`)
| Component | Technology | Rationale |
| :--- | :--- | :--- |
| **Framework** | React 19 + TypeScript | High-performance, strictly typed component architecture |
| **Build Tool** | Vite 8 | Lightning-fast HMR and optimized production bundles |
| **Styling** | Tailwind CSS v4 | Utility-first, clean responsive design with custom UI tokens |
| **Data Viz** | Recharts | Responsive Area and Bar charts for phenological curves |
| **Routing & Auth** | React Router v7 & Context API | Protected admin routes with JWT Bearer auth & offline fallback |
| **Icons** | Lucide React | Modern, consistent agronomic iconography |

### Backend Web API (`backend/`)
| Component | Technology | Rationale |
| :--- | :--- | :--- |
| **Framework** | .NET 10 Core (C#) | High throughput, modern asynchronous enterprise runtime |
| **Architecture** | Clean Architecture | Decoupled Domain, Application, Infrastructure, API |
| **ORM** | Entity Framework Core 10 | Code-first migrations and relational modeling |
| **Validation** | FluentValidation | Expressive, strongly typed business rule validation |
| **Cloud Storage** | Azure Blob Storage | Dedicated blob containers (`fd-species`, `fd-varieties`) for high-resolution photography |
| **Security & Secrets** | Azure Key Vault & Secret Manager | Enterprise secret injection via `DefaultAzureCredential` without credentials in source code |
| **API Docs** | Scalar OpenAPI | Modern, interactive API specification at `/scalar/v1` |

---

## 📂 Project Directory Structure

```text
FrutiDex/
├── .github/                       # CI/CD Workflows & GitHub configuration
├── backend/                       # .NET 10 Enterprise Solution
│   ├── FrutiDex.sln               # Visual Studio Solution File
│   └── src/
│       ├── FrutiDex.Domain/       # Pure business entities (Species, Variety, HarvestWindow)
│       ├── FrutiDex.Application/  # DTOs, Repository interfaces, Use Cases, Validators
│       ├── FrutiDex.Infrastructure/# EF Core, DbContext, DbSeeder, Repositories
│       └── FrutiDex.Api/          # REST Controllers, DI setup, Swagger config
├── data/
│   └── global_varieties_catalog.json # Canonical master catalog (24 species, 66 varieties, 331 windows)
├── docs/                          # Comprehensive technical design documents
│   ├── ARCHITECTURE.md            # Clean Architecture specification
│   ├── DATABASE.md                # Relational ERD and table dictionaries
│   ├── PROJECT_SPEC.md            # Functional requirements & user roles
│   └── ROADMAP.md                 # Development phases and milestones
├── frontend/
│   ├── admin_web/                 # React 19 + TypeScript Web Administration Portal
│   │   ├── src/
│   │   │   ├── api/               # Axios REST client with JWT Bearer interceptor & healthcheck
│   │   │   ├── components/        # Layout, StatCards, Recharts charts, CRUD & Image Upload Modals
│   │   │   ├── context/           # AuthContext (JWT Authentication & Demo Fallback)
│   │   │   ├── pages/             # Dashboard, Species, Varieties, Images Manager, 52-Week Matrix, Mobile Preview
│   │   │   └── types/             # TypeScript models aligned with .NET 10 DTOs
│   │   ├── package.json
│   │   └── vite.config.ts         # Reverse-proxy to http://localhost:5000/api
│   └── frutidex_app/              # Flutter Mobile Application
│       ├── lib/
│       │   ├── core/              # Theme, AppColors, AppStrings (Bilingual translations)
│       │   ├── data/              # Drift SQLite database, Seed data, Weather services
│       │   ├── domain/            # Entities (Species, Variety, HarvestWindow)
│       │   └── presentation/      # BLoCs, Pages, Modals, Cultivar Cards
│       └── test/                  # Automated unit and widget test suite
├── scripts/                       # Automation and validation utilities
│   ├── enrichment_data.py         # Multi-country harvest enrichment data
│   └── generate_full_catalog.py   # Synchronizes JSON catalog with Drift Dart seed
└── README.md                      # This comprehensive documentation
```

---

## 🚀 Getting Started & Installation

### Prerequisites
- **Flutter SDK**: `>= 3.24.0` ([Installation Guide](https://docs.flutter.dev/get-started/install))
- **.NET SDK**: `>= 10.0` ([Installation Guide](https://dotnet.microsoft.com/download))
- **Python**: `>= 3.10` (for data generation scripts)
- **Git**

---

### 1. Running the Mobile App (Flutter)

```bash
# Navigate to the mobile app directory
cd frontend/frutidex_app

# Fetch Flutter dependencies
flutter pub get

# Run static analysis (0 issues guaranteed)
flutter analyze

# Execute automated tests
flutter test

# Launch the app on your connected device or emulator
flutter run
```

*Note: The app is completely standalone out-of-the-box thanks to its embedded SQLite seed data.*

---

### 2. Running the Backend API (.NET 10)

```bash
# From the project root, navigate to the backend directory
cd backend

# Restore NuGet dependencies and build the solution
dotnet build FrutiDex.sln

# Run the REST API project
dotnet run --project src/FrutiDex.Api
```

Once running, access the interactive Scalar documentation at:  
👉 `http://localhost:5000/scalar/v1` or simply navigate to `http://localhost:5000` (automatically redirected)

#### Cloud Storage & Secret Management (Optional)
The backend supports **Azure Key Vault** (`https://frutidexkv.vault.azure.net/`) and **Azure Blob Storage** (`fd-species`, `fd-varieties`) for direct photographic uploads. For local development, you can configure your connection string safely via the .NET Secret Manager without modifying tracked files:
```bash
dotnet user-secrets set "AzureBlobStorage:ConnectionString" "<connection-string>" --project src/FrutiDex.Api
```
*(If no Azure Storage connection is configured, the API continues operating normally with default catalog photo URLs).*

---

### 3. Running the Web Administration Portal (React + Vite)

```bash
# Navigate to the admin web portal
cd frontend/admin_web

# Install npm dependencies
npm install

# Start the Vite development server
npm run dev
```

Open your browser at `http://localhost:5173`.
- **Default Seeded Admin Credentials**:
  - Email: `admin@frutidex.com`
  - Password: `Admin123!`

---

### 4. Regenerating Agronomic Catalog Data

If you modify or expand varieties, harvest dates, or agronomic metrics:

```bash
# Execute the generator script from the repository root
python scripts/generate_full_catalog.py
```
This updates both `data/global_varieties_catalog.json` and `frontend/frutidex_app/lib/data/database/catalog_seed_data.dart` in a single synchronized step.

---

## 🧪 Quality Assurance & Testing

The repository enforces strict continuous quality standards:
- **.NET 10 Build**: Compiles cleanly with `0 Warnings, 0 Errors`.
- **Flutter Analyze & Tests**: All 11 unit & widget tests pass with `0 issues found`.
- **React Admin Web**: TypeScript compiles strictly with `0 errors` and Vite production build succeeds cleanly.

Execute the test suites via:
```bash
# Flutter tests
cd frontend/frutidex_app && flutter test

# .NET compilation check
dotnet build backend/FrutiDex.sln

# React Admin Web build
cd frontend/admin_web && npm run build
```

---

## 📚 Data Sources & Scientific Acknowledgments

FrutiDex combines official multilateral open data with published phenological research:
1. **UN Food and Agriculture Organization (FAO)**: [FAO Crop Calendar API](https://cropcalendar.apps.fao.org/api/v1) for baseline global planting and harvesting timelines across 72 countries.
2. **National Agronomic Research Institutes**:
   - **INIA (Instituto de Investigaciones Agropecuarias, Chile)**: Stone fruit and cherry phenology in the Central Valley.
   - **IRTA & MAPA (España)**: Citrus and pome fruit standards in Mediterranean production zones.
   - **MIDAGRI (Perú)**: Blueberry and avocado harvest curves in coastal and highland valleys.
   - **USDA-ARS (United States Department of Agriculture)**: Pacific Northwest apple and cherry research.
   - **INTA (Argentina)**: Pome fruit calendars in the Alto Valle de Río Negro.
3. **Open-Meteo**: [Open-Meteo Agro-Weather API](https://open-meteo.com/en/docs/agro-weather-api) for non-commercial, open-access meteorological modeling.

---

## 🤖 Academic Honesty & AI Collaboration Disclosure

In accordance with Harvard CS50's academic integrity and AI collaboration policy, this project was developed by **Juan Pablo Urra (`ojitxslml`)** as the lead developer and domain architect, with collaborative assistance from **Antigravity (Google DeepMind / Gemini)** acting as an AI pair-programmer.

### Division of Contributions:
- **Concept, Design & Direction (Juan Pablo Urra)**: Project ideation, real-world horticultural problem framing, user experience workflow (catalog drill-down, harvest calendar timeline, favorites system), functional requirements, and continuous validation.
- **AI Pair-Programming & Implementation Assistance (Antigravity / Gemini)**:
  - **Data Engineering & Seed Pipeline**: Automated the Python synchronization scripts (`scripts/generate_full_catalog.py`, `scripts/enrichment_data.py`) to compile the canonical multi-country catalog (24 species, 66 varieties, 331 harvest windows) simultaneously into raw JSON and embedded Drift SQLite Dart code.
  - **Open-Meteo Agro-Weather Service**: Integrated live agricultural weather queries and calculated Growing Degree Days (GDD base 10°C) across global fruit valleys.
  - **Bilingual Localization System**: Co-designed the ubiquitous `LanguageCubit` and `AppStrings` localization engine for complete Spanish/English parity across all screens and datasets.
  - **Visual Asset Audit**: Assisted in conducting visual audits of Unsplash horticultural image URLs, replacing mismatched stock photos with authentic cultivar photography.
  - **Automated Testing Suite**: Implemented automated unit test suites (`frontend/frutidex_app/test/unit/`) validating calendar math, bilingual dictionaries, and value equality.
  - **Web Administration Portal & Agronomic Dashboards**: Developed the React 19 + TypeScript admin portal in `frontend/admin_web` and extended .NET 10 endpoints to allow full CRUD management of species, cultivars, °Brix, calibers, and multinational harvest windows with interactive Recharts visualizations and live mobile mockup synchronization.

---

## 📄 License & Academic Integrity

This project was developed by **ojitxslml** as the Final Project for **CS50's Introduction to Computer Science** (Harvard University / edX).  
Licensed under the [MIT License](LICENSE).


