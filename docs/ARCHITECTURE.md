# 🏗️ FrutiDex — Arquitectura del Sistema

El proyecto sigue los principios de **Clean Architecture** (Arquitectura Limpia) tanto en la aplicación móvil (Flutter) como en el backend (.NET 10 Core) y en la aplicación web administrativa (React + TypeScript), garantizando independencia de frameworks, alta testabilidad y separación rigurosa de responsabilidades.

---

## 1. La Regla de Dependencia
> **El código de las capas internas nunca debe conocer nada de las capas externas.**

Las dependencias fluyen siempre hacia el centro:

```
[ Capa de Presentación / UI / Controllers ]
                     ↓
         [ Capa de Aplicación ]
                     ↓
           [ Capa de Dominio ]   <--- Centro (Puro, sin dependencias)
                     ↑
     [ Capa de Datos / Infraestructura ]
```

---

## 2. Frontend Mobile (Flutter)

### 2.1. Estructura de Capas en `frontend/frutidex_app/lib/`

```
lib/
├── core/                        # Elementos compartidos transversales
│   ├── constants/               # Colores, strings bilingües, datos de países
│   ├── theme/                   # Configuración de Material Theme
│   └── utils/                   # Validadores, formateadores
├── domain/                      # CAPA CENTRAL (Lógica pura de negocio en Dart)
│   ├── entities/                # Modelos de negocio inmutables (Species, Variety, HarvestWindow)
│   ├── repositories/            # Interfaces abstractas (ISpeciesRepository, IVarietyRepository)
│   └── usecases/                # Casos de uso
├── data/                        # CAPA DE DATOS (Implementación concreta)
│   ├── database/                # Drift Database (SQLite tipado), tablas y seed embebido
│   ├── datasources/             # Fuentes de datos locales y clientes remotos
│   ├── models/                  # Mapeo a entidades de dominio
│   ├── repositories/            # Implementación concreta de los repositorios
│   └── services/                # AgroWeatherService (Open-Meteo)
└── presentation/                # CAPA DE INTERFAZ DE USUARIO
    ├── blocs/                   # Gestión reactiva de estado (BLoC / Cubit: Language, Favorites)
    ├── pages/                   # Pantallas completas (Catálogo, Ficha Técnica, Calendario 52 semanas)
    └── widgets/                 # Componentes visuales reutilizables (Tarjetas, badges °Brix, termómetros)
```

### 2.2. Tecnologías Mobile
- **Flutter 3.x + Dart 3.x**: Renderizado compilado de alto rendimiento a 60 FPS.
- **`flutter_bloc` / Cubit**: Gestión de estado predecible y desacoplada de los widgets.
- **Drift (SQLite)**: Base de datos relacional tipada y de alto rendimiento para entornos móviles 100% offline-first.
- **Open-Meteo API**: Servicio meteorológico y cálculo de Grados Día de Crecimiento (GDD base 10°C) sin requerir credenciales de API.

---

## 3. Web Administration Portal (React + TypeScript)

Ubicado en `frontend/admin_web/`, provee un panel de control completo para auditar métricas agronómicas, editar especificaciones de cultivares y subir fotografías a la nube:

```
frontend/admin_web/src/
├── api/                         # Axios client con interceptor de token JWT y healthcheck
├── components/                  # Layout, Sidebar, Navbar, StatCards, Modales CRUD
├── context/                     # AuthContext (autenticación JWT y roles)
├── pages/                       # Dashboard, Catálogo de Especies, Variedades, Gestor de Imágenes, Calendario
├── types/                       # Modelos TypeScript sincronizados con los DTOs de .NET 10
└── data/                        # Fallback catalog para resiliencia offline
```

### 3.1. Tecnologías Web
- **React 19 + TypeScript**: Tipado estricto y componentes modernos.
- **Vite 8**: Servidor de desarrollo ultrarrápido y empaquetado optimizado.
- **Tailwind CSS v4**: Diseño visual agronómico limpio y responsivo.
- **Recharts**: Curvas fenológicas de cosecha y distribución por especie.
- **Lucide React**: Iconografía agronómica coherente.

---

## 4. Backend (.NET 10 Core)

### 4.1. Estructura de Proyectos en `backend/src/`

```
backend/
├── FrutiDex.sln
└── src/
    ├── FrutiDex.Domain/          # Entidades centrales y Enums (Puro, sin dependencias)
    │   ├── Entities/             # Species, Variety, HarvestWindow, User, Favorite
    │   │   └── Translations/     # SpeciesTranslation, VarietyTranslation
    │   └── Enums/                # Hemisphere, UserRole
    │
    ├── FrutiDex.Application/     # Casos de uso, DTOs y contratos (Reglas del Negocio)
    │   ├── Dtos/                 # Request/Response DTOs
    │   ├── Interfaces/           # Repositorios, IBlobStorageService, IFaoCropCalendarService
    │   ├── Services/             # Lógica de aplicación
    │   ├── Common/Mappings/      # Métodos de extensión ToDto() de alto rendimiento
    │   └── Validators/           # FluentValidation
    │
    ├── FrutiDex.Infrastructure/  # Implementaciones técnicas (Detalle exterior)
    │   ├── Contexts/             # AppDbContext (EF Core 10)
    │   ├── Data/                 # DbSeeder con catálogo agronómico maestro
    │   ├── Repositories/         # SpeciesRepository, VarietyRepository, HarvestWindowRepository
    │   ├── Services/             # AzureBlobStorageService, PasswordHasher, JwtTokenGenerator
    │   └── Configurations/       # Fluent API EntityTypeConfiguration
    │
    └── FrutiDex.Api/             # Endpoints REST (Controllers), DI Wiring, Scalar OpenAPI
        ├── Controllers/          # Species, Varieties, Media, Auth, Favorites, FaoCalendar
        └── Middlewares/          # GlobalExceptionHandlerMiddleware
```

### 4.2. Almacenamiento en la Nube y Seguridad de Secretos
- **Azure Blob Storage (`Azure.Storage.Blobs`)**: Contenedores dedicados `fd-species` y `fd-varieties` configurados con nivel de acceso *Blob* para servir fotografías directamente a la web y a la app móvil sin sobrecargar el servidor backend.
- **Azure Key Vault & Secret Manager**: Soporte nativo para `DefaultAzureCredential` (`Azure.Identity`) en producción y `.NET Secret Manager` (`dotnet user-secrets`) en desarrollo local, asegurando que ninguna contraseña o cadena de conexión se almacene en el código ni en el repositorio Git.
- **Scalar OpenAPI**: Documentación interactiva moderna disponible en `/scalar/v1` con redirección automática desde la raíz `/`.

---

## 5. Estrategia Offline-First y Ecosistema Global

```mermaid
flowchart TD
    subgraph Mobile["Dispositivo Móvil (Terreno)"]
        UI_M["Flutter UI"] --> BLOC["BLoC / Cubit"]
        BLOC --> REPO_M["Repository"]
        REPO_M --> DRIFT[("Drift SQLite (Local)")]
        DRIFT -.->|"Lectura inmediata sin internet"| UI_M
        UI_M -.->|"Clima y GDD en tiempo real"| METEO["Open-Meteo API"]
    end

    subgraph WebAdmin["Portal de Administración (Web)"]
        UI_W["React 19 + TypeScript"] --> AXIOS["Axios (JWT Bearer)"]
        UI_W -.->|"Upload directo de fotos"| AZ_BLOB
    end

    subgraph Cloud["Backend & Servicios Cloud"]
        AXIOS --> API[".NET 10 Web API (Scalar)"]
        REPO_M -.->|"Sync periódica"| API
        API --> DB[("SQL Server / LocalDB")]
        API --> KV["Azure Key Vault (Secretos)"]
        API --> AZ_BLOB[("Azure Blob Storage (Fotos)")]
    end
```

1. **Lectura siempre local en móvil**: La aplicación Flutter opera 100% desconectada mediante su base de datos local SQLite (Drift) presembrada con 24 especies, 66 variedades y 331 ventanas de cosecha.
2. **Gestión centralizada en Web**: El portal de administración permite a los administradores actualizar calibres, grados Brix, ventanas de cosecha y subir fotografías directamente a Azure Blob Storage.
3. **Resiliencia y desacoplamiento**: Si los servicios en la nube no están disponibles, tanto el cliente móvil como la web administrativa activan mecanismos de fallback transparentes para no interrumpir la experiencia de usuario.
