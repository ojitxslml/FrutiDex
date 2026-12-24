<p align="center">
  <img src="frontend/frutidex_app/assets/brand/frutidex.png" alt="FrutiDex app icon" width="80" height="80">
</p>

# FrutiDex

#### Video Demo: <https://youtu.be/RQQBQPs3veA>

#### Description:

**FrutiDex** is an offline-first, bilingual (English and Spanish) technical fruit cultivar catalog, multinational harvest calendar, and companion web administration platform created as my **Harvard CS50x Final Project** (Juan Pablo Urra, GitHub: `ojitxslml`).

In commercial horticulture and global fruit export, generic labels like "cherry" or "apple" are not enough. Orchard managers, agronomists, and packing-house inspectors make daily decisions based on cultivar-level specifications: soluble solids (°Brix), equatorial caliber, titratable acidity, breeder or patent origin, skin coloration, and exact harvest weeks across both hemispheres. Those technical sheets are normally scattered across nursery brochures, PDFs, and spreadsheets, and rural orchards often have weak or nonexistent cellular coverage. FrutiDex brings that reference material into a single fast, structured mobile atlas that works fully offline from the first launch, paired with an ASP.NET Core Web API and a React administration portal for managing catalog data and photography.

---

### Core Capabilities

- **Illustrated Botanical Atlas (24 Species, 66 Cultivars):** Browse original botanical illustrations for 24 commercial fruit species, search globally or within a species, and inspect cultivar profiles with origin, °Brix ranges, standard caliber, acidity, skin color swatches, and localized descriptions.
- **Interactive 52-Week Harvest Calendar (331 Windows, 19 Countries):** Pick any producing country and week of the year to view active harvest windows with automatic Southern/Northern Hemisphere seasonal awareness. When online, live valley weather metrics (temperature, relative humidity, and agronomic advice) are fetched from Open-Meteo.
- **Offline-First Storage, Favorites, Bilingual UI & Dark Mode:** The built-in catalog and local Favorites are stored on-device in SQLite via Drift. Users can switch between English and Spanish across both UI labels and botanical records, and choose Light, Dark, or System appearance.
- **Web Administration Portal & REST API:** Authorized administrators can authenticate with JWT sessions, recover passwords through time-limited emailed tokens, explore phenological charts, edit species and cultivars, preview mobile layouts, and upload or assign photography stored in Azure Blob Storage.

---

### App Screenshots

| Illustrated catalog | Royal Gala profile |
| :---: | :---: |
| <img src="docs/capturas/catalogo.webp" alt="Mobile catalog featuring a cherry illustration and species cards" width="260"> | <img src="docs/capturas/royal-gala.webp" alt="Royal Gala profile showing a photo, Brix values, and fruit size" width="260"> |

| Country picker | Harvest calendar in dark mode |
| :---: | :---: |
| <img src="docs/capturas/paises.webp" alt="Country picker with search and flags" width="260"> | <img src="docs/capturas/calendario.webp" alt="Weekly harvest calendar in dark mode" width="260"> |

---

### Project Architecture & Files

FrutiDex is organized into three decoupled applications plus data pipelines and documentation:

- **Mobile App — `frontend/frutidex_app/` (Flutter / Dart):**
  - `lib/main.dart`: Boots the local Drift database, runs the initial seeder when empty, starts background photo synchronization, and wires BLoC/Cubit providers.
  - `lib/core/`: Design tokens and light/dark themes (`theme/app_theme.dart`), bilingual dictionary (`localization/app_strings.dart`), application constants (`constants/app_constants.dart`), and country metadata (`constants/country_data.dart`).
  - `lib/data/`: Drift SQLite schema v5 and non-destructive migrations (`database/app_database.dart`), bundled seed data (`database/catalog_seed_data.dart`, `database/data_seeder.dart`), species illustration mapping (`database/species_plates.dart`), DAOs (`dao/species_dao.dart`, `variety_dao.dart`, `favorite_dao.dart`), offline-first repository with background sync (`repositories/catalog_repository_impl.dart`), and Open-Meteo client (`services/agro_weather_service.dart`).
  - `lib/domain/`: Clean domain models (`SpeciesModel`, `VarietyModel`, `HarvestWindowModel`) and the `CatalogRepository` contract.
  - `lib/presentation/`: Reactive state management (`SpeciesBloc`, `VarietyBloc`, `HarvestCalendarBloc`, `FavoritesBloc`, `LanguageCubit`, `CountryCubit`, `ThemeCubit`), six screens (`HomeScreen`, `CatalogScreen`, `SpeciesVarietiesScreen`, `VarietyDetailScreen`, `HarvestCalendarScreen`, `FavoritesScreen`), and reusable widgets (`CatalogImage`, `CountryFlag`, `MetricGauge`, `SpeciesCardLarge`, `VarietyCard`, `CountrySelectorSheet`, `LanguageSelectorButton`, `ThemeSelectorButton`).
  - `assets/` & `test/`: Bundled app icon (`brand/frutidex.png`), 24 WebP botanical plates (`species/`), local country flags (`flags/`), and 18 automated unit and widget tests (`test/`).

- **Web Administration Portal — `frontend/admin_web/` (React 19 / TypeScript / Vite):**
  - `vite.config.ts`: Runs the dev server on port `3000` and proxies `/api` requests to the backend at `http://localhost:5274`.
  - `src/api/client.ts` & `src/context/AuthContext.tsx`: Axios REST client with JWT Bearer handling, health checks, and validated admin session state via `GET /api/auth/me`.
  - `src/pages/`: `LoginPage` (including token-based password recovery), `DashboardPage`, `SpeciesPage`, `VarietiesPage`, `ImagesPage`, `HarvestCalendarPage`, and `MobilePreviewPage`.
  - `src/components/`: Analytics charts (`HarvestCurveChart`, `SpeciesBreakdownChart`, `StatCard`), image tools (`ImagePicker`, `CatalogPhoto`), CRUD modals (`SpeciesModal`, `VarietyModal`), layout shell, and `ThemeSelector`.

- **Backend REST API — `backend/` (.NET 10 / C# Clean Architecture):**
  - `FrutiDex.Domain`: Core entities (`Species`, `Variety`, `HarvestWindow`, `Favorite`, `User`, translation entities) and enums (`Hemisphere`, `UserRole`).
  - `FrutiDex.Application`: DTOs, mapping extensions, interfaces, and business services (`AuthService`, `SpeciesService`, `VarietyService`, `FavoriteService`).
  - `FrutiDex.Infrastructure`: EF Core SQL Server `AppDbContext`, entity configurations, migrations, `DbSeeder`, repositories, `AzureBlobStorageService`, `JwtTokenGenerator`, `PasswordHasher` (BCrypt), and `FaoCropCalendarService`.
  - `FrutiDex.Api`: `Program.cs` (OpenAPI + Scalar docs at `/scalar/v1`, JWT `session_version` validation, rate-limited password recovery, optional Azure Key Vault loading), `GlobalExceptionHandlerMiddleware`, and REST controllers (`AuthController`, `PasswordRecoveryController`, `SpeciesController`, `VarietiesController`, `FavoritesController`, `MediaController`, `FaoCalendarController`).

- **Data, Scripts & Documentation:**
  - `data/global_varieties_catalog.json`: Canonical source dataset (24 species, 66 varieties, 331 harvest windows).
  - `scripts/`: `generate_full_catalog.py` (syncs JSON into Dart seed code), `enrichment_data.py`, `audit_catalog.py`, and `audit_weeks.py`.
  - `docs/`: Technical references (`ARCHITECTURE.md`, `DATABASE.md`, `PROJECT_SPEC.md`, `ROADMAP.md`, `IMAGE_CREDITS.md`, PDF verification reports, and app screenshots).

---

### Key Design Decisions

1. **True Offline-First Experience:** Embedding the catalog in SQLite (Drift) and bundling botanical WebP plates and country flags guarantees instant startup and zero-latency field queries without internet access.
2. **Safe Schema Evolution & Live Photo Streams:** Mobile image slots use `CatalogImage` streams backed by Drift. Schema migrations (`v1` through `v5`) upgrade legacy default assets cleanly while preserving custom photos edited from the admin portal.
3. **Clean Separation Across Three Stacks:** Applying Clean Architecture and BLoC/Cubit on mobile and a 4-project Clean Architecture layout on `.NET 10` keeps domain rules testable and decoupled from storage, UI, and external APIs.
4. **Security & Secret Hygiene:** Admin JWTs include a `session_version` derived from the user's password hash, so resetting a password immediately revokes older tokens. Recovery endpoints use ASP.NET Core Data Protection tokens with rate limiting, and cloud/SMTP credentials stay outside Git via Azure Key Vault or `dotnet user-secrets`.

---

### How to Run & Verify

**Prerequisites:** Flutter SDK (`>= 3.24`), .NET 10 SDK, Node.js (`>= 20`), and Python 3.10+.

```bash
# 1. Mobile App (Flutter) — works offline out of the box
cd frontend/frutidex_app
flutter pub get
flutter analyze
flutter test
flutter run

# 2. Backend API (.NET 10) — Scalar docs at http://localhost:5274/scalar/v1
cd backend
dotnet build FrutiDex.sln
dotnet run --project src/FrutiDex.Api
# Optional secrets for cloud uploads, JWT signing, or SMTP recovery:
# dotnet user-secrets set "AzureBlobStorage:ConnectionString" "<connection-string>" --project src/FrutiDex.Api

# 3. Web Admin Portal (React + Vite) — opens on http://localhost:3000
cd frontend/admin_web
npm install
npm run dev
# Production build: npm run build

# 4. Catalog Pipeline & Audits (from repo root)
python scripts/generate_full_catalog.py
python scripts/audit_catalog.py
python scripts/audit_weeks.py
```

---

### AI Assistance, Image Credits & License

- **AI Assistance:** In accordance with CS50x final project policy, **Codex (OpenAI)** and **Gemini (Google)** were used as support tools to refine visual design, implement complex features, author tests, and assist with integrations. AI-assisted modules are documented in source code comments throughout the repository.
- **Image Credits:** Species plates are original WebP illustrations created for FrutiDex; cultivar photography attributions and licenses are documented in [docs/IMAGE_CREDITS.md](docs/IMAGE_CREDITS.md).
- **License:** Distributed under the [MIT License](LICENSE).
