# 🍎 FrutiDex — Technical Fruit Variety Catalog & Harvest Calendar

> **Harvard CS50's Introduction to Computer Science — Final Project**  
> **Author:** Juan Pablo Urra (`ojitxslml`) | [Watch Video Demonstration](https://youtu.be/)  
> **Stack:** Flutter (Mobile) • React 19 + TypeScript (Admin Web) • .NET 10 Web API (Backend)

---

## 📌 Overview

**FrutiDex** is an offline-first agronomic catalog and export harvest calendar engineered for fruit growers, agricultural engineers, and packing inspectors. Unlike consumer-facing apps, it tracks precise **cultivar-level metrics**: Soluble Solids (°Brix), equatorial caliber (mm), titratable acidity, breeder patents, and active 52-week commercial harvest windows across 19 agricultural countries.

It solves three critical field challenges:
1. **Rural Connectivity Gaps**: Operates 100% offline via an embedded SQLite database (Drift).
2. **Fragmented Technical Sheets**: Unifies scattered nursery catalogs and PDFs into a single, standardized interface.
3. **Hemispheric Seasons**: Maps counter-seasonal export supply between Northern and Southern hemisphere crop cycles.

---

## 🌟 Distinctiveness and Complexity (CS50 Requirement)

FrutiDex surpasses standard web/mobile CRUD projects across multiple dimensions of engineering depth:

- **Enterprise Clean Architecture Across Three Stacks**:
  - **Mobile (Flutter 3.x)**: Implements Uncle Bob's Clean Architecture (Domain, Data, Presentation) with reactive state via BLoC/Cubit and zero-latency local queries using Drift (type-safe SQLite).
  - **Backend (.NET 10 / C#)**: Decoupled into 4 projects (`Domain`, `Application`, `Infrastructure`, `Api`) with Entity Framework Core, FluentValidation, Azure Blob Storage, and Azure Key Vault integration.
  - **Admin Web (React 19 + TypeScript + Vite)**: Modern dashboard with Recharts phenological curves, live mobile preview, and JWT authentication with offline fallback.
- **Complex Agronomic Domain Engine**: Evaluates **24 botanical species**, **66 elite cultivars**, and **331 harvest windows** across 19 nations, factoring in commercial maturity, caliber thresholds, and hemispheric seasonal inversion.
- **Live Agro-Weather & Growing Degree Days (GDD)**: Integrates the Open-Meteo API to calculate cumulative GDD (base 10°C), frost risk alerts, and real-time thermal metrics for major agricultural valleys (e.g., Curicó, Yakima, San Joaquin).
- **Ubiquitous Dual-Layer Localization**: UI strings and botanical data models are independently localized in Spanish and English with zero language leakage.
- **Automated Data Pipeline & Cloud Sync**: Includes a Python compilation pipeline (`scripts/generate_full_catalog.py`) that syncs canonical JSON data with Dart SQLite seeds, alongside live background synchronization between the mobile app, REST API, and Azure Blob Storage.

---

## 🏛️ Architecture & Tech Stack

| Layer | Technologies | Core Role |
| :--- | :--- | :--- |
| **Mobile App** | Flutter 3.x, Dart, BLoC / Cubit, Drift (SQLite), Dio | 100% offline-first catalog, 52-week harvest scrubber, local favorites & background sync |
| **Admin Web** | React 19, TypeScript, Vite, Tailwind CSS v4, Recharts | Variety & harvest window administration, phenological curves, Azure photo uploads |
| **Backend API** | .NET 10 Core, C#, EF Core 10, Scalar OpenAPI | RESTful API, relational data modeling, Azure Blob Storage & Key Vault secret injection |
| **Pipelines & Data** | Python 3.10+, Open-Meteo API, FAO Crop Calendar data | Automated catalog generation, compile-time SQLite seeding & agro-weather modeling |

---

## 📂 Project Structure

```text
FrutiDex/
├── backend/                       # .NET 10 Enterprise Solution
│   ├── src/FrutiDex.Domain/       # Core entities (Species, Variety, HarvestWindow)
│   ├── src/FrutiDex.Application/  # DTOs, interfaces, use cases & FluentValidation
│   ├── src/FrutiDex.Infrastructure/ # EF Core, SQLite/SQL Server, Azure Blob Storage & Seeder
│   └── src/FrutiDex.Api/          # REST Controllers, JWT auth, middleware & Scalar OpenAPI
├── frontend/
│   ├── frutidex_app/              # Flutter Mobile Application (Clean Architecture + BLoC + Drift)
│   │   ├── lib/core/              # Themes, design tokens & bilingual localization (ES/EN)
│   │   ├── lib/data/              # Drift SQLite database, DAO, seeds & weather services
│   │   └── lib/presentation/      # BLoCs, catalog pages, harvest matrix & detail sheets
│   └── admin_web/                 # React 19 + TypeScript + Vite Management Portal
│       └── src/                   # Components, pages, Recharts analytics & Axios API client
├── data/                          # Canonical agronomic datasets (JSON)
├── docs/                          # Architecture, database ERD, and specification docs
└── scripts/                       # Python catalog generation and enrichment scripts
```

---

## 🚀 Quickstart & Execution Guide

### 1. Mobile App (Flutter)
```bash
cd frontend/frutidex_app
flutter pub get
flutter test        # Runs unit and widget tests (11 passing tests)
flutter run         # Starts the app (fully functional offline out-of-the-box)
```

### 2. Backend API (.NET 10)
```bash
cd backend
dotnet build FrutiDex.sln
dotnet run --project src/FrutiDex.Api
```
*API & Scalar documentation are available at `http://localhost:5274` (or `http://localhost:5000`). Cloud storage via Azure Blob Storage is optional and configured via `dotnet user-secrets`.*

### 3. Web Administration Portal (React + Vite)
```bash
cd frontend/admin_web
npm install
npm run dev         # Launches Vite dev server at http://localhost:5173
```
*Default admin credentials: `admin@frutidex.com` / `Admin123!`*

### 4. Catalog Data Generation (Optional)
```bash
python scripts/generate_full_catalog.py  # Synchronizes data/ JSON with Flutter Drift SQLite seeds
```

---

## 🧪 Quality Assurance & Test Verification

All sub-projects maintain strict continuous quality gates:
- **Mobile**: `flutter analyze` reports `0 issues found`; `flutter test` executes 11 passing unit/widget tests.
- **Backend**: `dotnet build` succeeds with `0 Warnings, 0 Errors`.
- **Web**: TypeScript compiler and Vite production build (`npm run build`) pass with `0 errors`.

---

## 🤖 Academic Honesty & AI Collaboration Disclosure

Developed by **Juan Pablo Urra (`ojitxslml`)** as the Final Project for **CS50's Introduction to Computer Science** (Harvard University), with AI pair-programming assistance from **Antigravity (Google DeepMind / Gemini)**.

- **Juan Pablo Urra**: Project concept, agronomic problem definition, architectural requirements, UX/UI workflows, verification, and technical direction.
- **AI Pair-Programming (Antigravity)**: Assistance in data engineering scripts, Open-Meteo GDD calculations, bilingual dictionary structure, automated test authoring, and React/Flutter integration.

---

## Créditos fotográficos

[Fuentes, autoría y licencias de las imágenes](docs/IMAGE_CREDITS.md).

## 📄 License

Licensed under the [MIT License](LICENSE).
