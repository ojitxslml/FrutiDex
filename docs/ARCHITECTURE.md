# 🏗️ FrutiDex — Arquitectura del Sistema

El proyecto sigue **Clean Architecture** (Arquitectura Limpia) tanto en la aplicación móvil (Flutter) como en el backend (.NET Core), garantizando independencia de frameworks, alta testabilidad y separación clara de responsabilidades.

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
│   ├── constants/               # Colores, strings, rutas
│   ├── theme/                   # Configuración de Material Theme
│   └── utils/                   # Validadores, formateadores
├── domain/                      # CAPA CENTRAL (Lógica pura de negocio en Dart)
│   ├── entities/                # Modelos de negocio inmutables (Species, Variety)
│   ├── repositories/            # Interfaces abstractas (ISpeciesRepository)
│   └── usecases/                # Casos de uso (GetHarvestCalendar, SearchVarieties)
├── data/                        # CAPA DE DATOS (Implementación concreta)
│   ├── datasources/             # IsarLocalDataSource, ApiRemoteDataSource
│   ├── models/                  # Isar Collections / DTOs con mapeo a entidades
│   └── repositories/            # Implementación concreta de los repositorios
└── presentation/                # CAPA DE INTERFAZ DE USUARIO
    ├── blocs/                   # Gestión reactiva de estado (BLoC / Cubit)
    ├── pages/                   # Pantallas completas (Especies, Detalle, Calendario)
    └── widgets/                 # Componentes visuales reutilizables
```

### 2.2. Tecnologías Mobile
- **Flutter + Dart**: Renderizado nativo compilado.
- **flutter_bloc**: Gestión de estado predecible, desacoplada de los widgets.
- **Isar Database**: Base de datos NoSQL de altísimo rendimiento para entornos móviles offline-first.

---

## 3. Backend (.NET 10 Core)

### 3.1. Estructura de Proyectos en `backend/src/`

```
backend/
├── FrutiDex.sln
└── src/
    ├── FrutiDex.Domain/          # Entidades centrales y Enums (Puro)
    │   ├── Entities/             # Species, Variety, HarvestWindow, User, Favorite
    │   │   └── Translations/     # SpeciesTranslation, VarietyTranslation
    │   └── Enums/                # Hemisphere, UserRole
    │
    ├── FrutiDex.Application/     # Casos de uso, DTOs y contratos (Reglas del Negocio)
    │   ├── Dtos/                 # Request/Response DTOs
    │   ├── Interfaces/           # ISpeciesRepository, IVarietyRepository, IFavoriteRepository
    │   ├── Services/             # Lógica de aplicación
    │   ├── Common/Mappings/      # Métodos de extensión ToDto() sin overhead
    │   └── Validators/           # FluentValidation
    │
    ├── FrutiDex.Infrastructure/  # Implementaciones técnicas (Detalle exterior)
    │   ├── Contexts/             # AppDbContext (EF Core)
    │   ├── Repositories/         # SpeciesRepository, VarietyRepository (implementan Application.Interfaces)
    │   └── Configurations/       # Fluent API EntityTypeConfiguration
    │
    └── FrutiDex.Api/             # Endpoints REST (Controllers), DI Wiring, Swagger
        └── Controllers/
```

### 3.2. Responsabilidad y Flujo de Dependencias

- **`Domain`**: Depende de **nadie**. Contiene solo el modelo conceptual del negocio.
- **`Application`**: Depende solo de **`Domain`**. Define las interfaces de repositorios que necesita.
- **`Infrastructure`**: Depende de **`Application`** y **`Domain`**. Implementa el acceso real a SQL Server.
- **`Api`**: Depende de **`Application`** e **`Infrastructure`** (solo para configurar el contenedor de Inyección de Dependencias en `Program.cs`).

---

## 4. Estrategia Offline-First y Sincronización

```mermaid
flowchart TD
    subgraph Mobile["Dispositivo Móvil (Terreno)"]
        UI["Interfaz Flutter (UI)"] --> BLOC["BLoC (Estado)"]
        BLOC --> REPO["Repository"]
        REPO --> LOCAL["Isar Database (Local)"]
        LOCAL -.->|"Lectura inmediata sin red"| UI
    end

    subgraph Cloud["Nube (Azure / Conexión disponible)"]
        REPO -.->|"Sincronización periódica / manual"| API[".NET Core REST API"]
        API --> DB[(SQL Server)]
    end
```

1. **Lectura siempre local**: La UI de Flutter **nunca** espera a la red para mostrar datos. Siempre lee desde Isar DB.
2. **Carga inicial (Seed)**: La aplicación incluye un conjunto de datos inicial preempaquetado o descargable para funcionar desde el minuto cero sin conexión.
3. **Sincronización incremental**: Cuando hay conexión disponible, el cliente consulta los registros modificados a partir de un timestamp (`updated_at`), actualizando la base local Isar sin sobrescribir información local del usuario (como sus favoritos).

