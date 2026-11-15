# 🗺️ FrutiDex — Plan de Desarrollo y Estado del Proyecto

Este documento define las etapas del proyecto y su estado de ejecución para el **Proyecto Final de CS50** y la plataforma agronómica integral.

---

## 🎯 Enfoque Estratégico

El proyecto se estructuró en tres fases de ingeniería interconectadas:

```
[ Fase 1: MVP Mobile CS50 ] ➔ [ Fase 2: Backend & Web Admin ] ➔ [ Fase 3: Cloud & Storage ]
   (Flutter 100% Offline)       (.NET 10 API + React Admin)       (Azure Blobs + Key Vault)
```

---

## 🟢 Fase 1: MVP Mobile CS50 (Completada ✅)
**Objetivo**: Entregar una aplicación móvil nativa funcional, atractiva y de alta calidad técnica con funcionamiento 100% offline.

- [x] **1. Capa de Dominio (Flutter)**:
  - Entidades puras e inmutables: `Species`, `Variety`, `HarvestWindow`.
  - Contratos de repositorio abstractos: `ISpeciesRepository`, `IVarietyRepository`.
- [x] **2. Capa de Datos (Drift SQLite)**:
  - Esquema relacional tipado con tablas `SpeciesEntries`, `VarietyEntries`, `HarvestWindowEntries`, `FavoriteEntries`.
  - Precarga de datos canónicos compilados (*Seed Data* con 24 especies, 66 variedades y 331 ventanas de cosecha).
  - Consultas y filtrado optimizado por semana del año (1 a 52), país y hemisferio.
- [x] **3. Capa de Presentación (BLoC / Cubit + UI)**:
  - Gestión reactiva de idioma (`LanguageCubit`) con soporte bilingüe integral (ES / EN).
  - Gestión reactiva de favoritos locales (`FavoritesCubit`).
  - Pantalla principal: Grid visual de 24 especies con buscador y conteo de variedades.
  - Pantalla de lista de variedades por especie con métricas agronómicas clave.
  - Ficha técnica completa con gauges visuales (°Brix, acidez, calibres, coloración y países productores).
  - Calendario interactivo de 52 semanas con slider de tiempo y selector de país.
  - Integración en tiempo real con Open-Meteo Agro-Weather API y cálculo de Grados Día (GDD base 10°C).
- [x] **4. Calidad y Entregables CS50**:
  - Suite de 11 pruebas automatizadas unitarias y de widgets con 0 fallos.
  - `README.md` exhaustivo con descripción, justificación técnica y divulgación de honestidad académica.

---

## 🔵 Fase 2: Backend y Portal de Administración (Completada ✅)
**Objetivo**: Desarrollar la API empresarial y el panel de administración web para gestionar el catálogo desde la nube.

- [x] **1. Dominio y Aplicación (.NET 10 Core)**:
  - Modelado de entidades `Species`, `Variety`, `HarvestWindow`, `User`, `Favorite`.
  - Mapeo de DTOs de alto rendimiento y validaciones con FluentValidation.
- [x] **2. Infraestructura y Base de Datos**:
  - `AppDbContext` con Entity Framework Core 10 (SQL Server / LocalDB).
  - Migraciones de base de datos y `DbSeeder` con catálogo agronómico maestro.
  - Autenticación JWT Bearer segura y hashing de contraseñas con BCrypt.
- [x] **3. API Endpoints y Documentación**:
  - Endpoints públicos y protegidos: `/api/species`, `/api/varieties`, `/api/auth`, `/api/favorites`, `/api/media`.
  - Integración de **Scalar OpenAPI** en `/scalar/v1` con redirección automática desde la raíz.
- [x] **4. Web Administration Portal (React + TypeScript)**:
  - Portal web moderno en `frontend/admin_web` (Vite 8 + Tailwind CSS v4 + Recharts).
  - Dashboard con métricas globales, curvas fenológicas de cosecha y distribución por especie.
  - Modales CRUD completos para especies y variedades con edición de calibres, °Brix y orígenes.
  - Módulo de emulador y previsualización móvil en tiempo real.
  - Gestor de imágenes dedicado (`/images`) con auditoría de fotos y presets de alta resolución.

---

## 🟠 Fase 3: Cloud Storage y Gestión Segura de Secretos (Completada ✅)
**Objetivo**: Alojamiento en la nube de recursos multimedia y gestión empresarial de credenciales.

- [x] **1. Azure Blob Storage**:
  - Integración de `Azure.Storage.Blobs` en `FrutiDex.Infrastructure`.
  - Contenedores dedicados `fd-species` y `fd-varieties` con nivel de acceso *Blob* para descarga pública directa.
  - Endpoints de subida directa: `POST /api/media/upload/species` y `POST /api/media/upload/variety`.
  - Botones de carga directa desde PC ("Subir desde mi PC") en los modales de la web administrativa.
- [x] **2. Azure Key Vault & Secret Manager**:
  - Soporte de Azure Key Vault (`https://frutidexkv.vault.azure.net/`) mediante `DefaultAzureCredential` (`Azure.Identity`).
  - Soporte para .NET Secret Manager (`dotnet user-secrets`) en desarrollo local para garantizar que cero credenciales se expongan en Git.
- [x] **3. Preparación Multi-Hosting**:
  - Soporte nativo para despliegue en Azure (App Service / Container Apps) o en plataformas externas (Railway, Render, AWS, Docker) mediante variables de entorno estándar.
