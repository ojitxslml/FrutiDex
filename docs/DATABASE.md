# 🗄️ FrutiDex — Modelo de Datos

Este documento define el modelo de datos relacional para el Backend (SQL Server con Entity Framework Core) y su equivalente local offline en Flutter (Drift SQLite).

---

## 1. Diagrama Entidad-Relación (ERD)

```mermaid
erDiagram
    USERS ||--o{ FAVORITES : "guarda"
    SPECIES ||--o{ SPECIES_TRANSLATIONS : "tiene traducciones"
    SPECIES ||--o{ VARIETIES : "contiene"
    VARIETIES ||--o{ VARIETY_TRANSLATIONS : "tiene traducciones"
    VARIETIES ||--o{ FAVORITES : "marcada como favorita en"
    VARIETIES ||--o{ HARVEST_WINDOWS : "tiene periodos de cosecha"

    USERS {
        int id PK
        string email UK
        string password_hash
        string display_name
        string role "admin | user"
        datetime created_at
        datetime updated_at
    }

    SPECIES {
        int id PK
        string scientific_name "Prunus avium (latín universal)"
        string icon_name "Identificador de ícono o asset"
        datetime created_at
        datetime updated_at
    }

    SPECIES_TRANSLATIONS {
        int id PK
        int species_id FK
        string language_code "es | en | pt"
        string common_name "Cerezo | Sweet Cherry"
        string description
    }

    VARIETIES {
        int id PK
        int species_id FK
        string name "Santina, Lapins (nombre comercial global)"
        string breeder_origin "Canadá (Summerland)"
        float brix_min "Grados Brix mínimos"
        float brix_max "Grados Brix máximos"
        float acidity_level "Nivel de acidez (g/L málico)"
        string caliber_standard "28-30mm (Jumbo)"
        string hex_color_sample "#58111A"
        string image_url "URL o path local de la foto"
        datetime created_at
        datetime updated_at
    }

    VARIETY_TRANSLATIONS {
        int id PK
        int variety_id FK
        string language_code "es | en | pt"
        string description "Descripción en el idioma correspondiente"
        string skin_color_description "Rojo caoba oscuro | Dark mahogany red"
    }

    HARVEST_WINDOWS {
        int id PK
        int variety_id FK
        int start_week "Semana del año (1 a 52)"
        int end_week "Semana del año (1 a 52)"
        string hemisphere "south | north"
        string region_name "Ej: Valle Central, O'Higgins"
    }

    FAVORITES {
        int id PK
        int user_id FK
        int variety_id FK
        datetime created_at
    }
```

---

## 2. Diccionario de Tablas

### 2.1. Tabla: `Species`
Representa la fruta a nivel general. Permite agrupar las variedades en categorías biológicas y comerciales.
- **`id`** (INT, PK): Identificador único auto-incremental.
- **`common_name`** (NVARCHAR(100), NOT NULL): Nombre común en español (ej. *Cerezo, Manzano, Arándano*).
- **`scientific_name`** (NVARCHAR(150), NULL): Nombre binomial científico (ej. *Prunus avium*).
- **`description`** (NVARCHAR(MAX), NULL): Descripción introductoria de la especie.
- **`icon_name`** (NVARCHAR(50), NULL): Nombre del ícono o recurso visual asociado.

### 2.2. Tabla: `Varieties`
El núcleo de la aplicación. Describe cada clon o variante comercial con sus especificaciones de calidad agronómica.
- **`id`** (INT, PK): Identificador único.
- **`species_id`** (INT, FK ➔ `Species.id`, NOT NULL): Relación obligatoria con su especie.
- **`name`** (NVARCHAR(100), NOT NULL): Nombre comercial de la variedad (ej. *Santina, Sweet Heart, Crisp Pink*).
- **`breeder_origin`** (NVARCHAR(150), NULL): País, universidad u obtentor de origen.
- **`brix_min` / `brix_max`** (FLOAT, NULL): Rango técnico de azúcares solubles esperados a cosecha.
- **`acidity_level`** (FLOAT, NULL): Nivel de acidez promedio.
- **`caliber_standard`** (NVARCHAR(50), NULL): Calibre esperado (mm o clasificación de empaque).
- **`skin_color_description`** (NVARCHAR(100), NULL): Descripción organoléptica del color exterior.
- **`hex_color_sample`** (VARCHAR(9), NULL): Código de color hexadecimal para previsualización en UI móvil.
- **`image_url`** (NVARCHAR(500), NULL): Ruta o enlace a fotografía ilustrativa.

### 2.3. Tabla: `HarvestWindows`
Modela el momento oportuno de recolección. Está separada de la variedad porque:
1. Una misma variedad se cosecha en semanas distintas según el hemisferio (ej. Diciembre en Chile vs. Junio en España).
2. Permite modelar cosechas tempranas o tardías por región o valle agroclimático.
- **`id`** (INT, PK).
- **`variety_id`** (INT, FK ➔ `Varieties.id`, NOT NULL).
- **`start_week`** (INT, NOT NULL): Semana del año ISO-8601 (1 a 52).
- **`end_week`** (INT, NOT NULL): Semana final estimada de cosecha (1 a 52).
- **`hemisphere`** (VARCHAR(10), NOT NULL): `"south"` o `"north"`.
- **`region_name`** (NVARCHAR(100), NULL): Región o valle geográfico específico.

### 2.4. Tabla: `Users`
Gestión de cuentas para sincronización y permisos de administración.
- **`id`** (INT, PK).
- **`email`** (NVARCHAR(256), UNIQUE, NOT NULL).
- **`password_hash`** (NVARCHAR(MAX), NOT NULL).
- **`display_name`** (NVARCHAR(100), NOT NULL).
- **`role`** (VARCHAR(20), NOT NULL, DEFAULT `'user'`): `"admin"` o `"user"`.

### 2.5. Tabla: `Favorites`
Almacena las variedades marcadas como favoritas por los usuarios registrados.
- **`id`** (INT, PK).
- **`user_id`** (INT, FK ➔ `Users.id`, NOT NULL).
- **`variety_id`** (INT, FK ➔ `Varieties.id`, NOT NULL).

---

## 3. Modelo Local en Mobile (Drift Database / SQLite)

En la app móvil con Flutter (`frontend/frutidex_app/lib/data/database/`), las tablas de **Drift** (`AppDatabase`) proporcionan almacenamiento relacional tipado y compilado con SQLite:

1. **`SpeciesEntries`**: Tabla local indexada por `id` y nombres científicos y comunes bilingües.
2. **`VarietyEntries`**: Tabla local con índices en:
   - `speciesId` (para cargar variedades por especie instantáneamente).
   - `name` (para el buscador agronómico en tiempo real).
   - `brixMin`, `brixMax`, `acidityLevel` y `caliberStandard`.
3. **`HarvestWindowEntries`**: Permite consultas directas de calendario 52 semanas:
   * *"Mostrar variedades activas donde `startWeek <= semanaSeleccionada && endWeek >= semanaSeleccionada`"* filtradas por país o hemisferio.
4. **`FavoriteEntries`**: Para agrónomos en terreno, los favoritos se persisten localmente en el dispositivo sin requerir registro ni conexión a internet.
5. **`catalog_seed_data.dart`**: Semilla canónica compilada a partir de `scripts/generate_full_catalog.py` que preinserta las 24 especies, 66 variedades y 331 ventanas de cosecha al crear la base de datos por primera vez.
