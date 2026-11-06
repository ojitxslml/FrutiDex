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
├── FrutiDex.slnx
└── src/
    ├── FrutiDex.Domain/          # Entidades centrales, Enums y contratos
    ├── FrutiDex.Application/     # Casos de uso, DTOs, validaciones y servicios
    ├── FrutiDex.Infrastructure/  # Entity Framework Core, SQL Server, Auth/JWT
    └── FrutiDex.Api/             # Endpoints REST (Controllers), Middleware, Swagger
```

### 3.2. Responsabilidad de cada Proyecto

| Proyecto | Tipo | Responsabilidad |
| :--- | :--- | :--- |
| **`FrutiDex.Domain`** | Class Library | Entidades del negocio (`Species`, `Variety`, `HarvestWindow`), interfaces de repositorios. No tiene dependencias de librerías externas. |
| **`FrutiDex.Application`** | Class Library | Lógica de la aplicación, DTOs de entrada y salida, contratos de servicios. Solo referencia a `Domain`. |
| **`FrutiDex.Infrastructure`** | Class Library | Acceso a SQL Server mediante EF Core, migraciones, persistencia real. Implementa los contratos de `Domain` y `Application`. |
| **`FrutiDex.Api`** | Web API | Controladores HTTP, inyección de dependencias, configuración de CORS, Swagger y autenticación. |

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

