# 🍎 FrutiDex — Especificación del Proyecto

## 1. Visión y Propósito
**FrutiDex** es una herramienta técnica móvil orientada al sector agrícola, huertos comerciales y la agroexportación. Su objetivo es permitir a agrónomos, inspectores de calidad, jefes de huerto y entusiastas identificar, catalogar y consultar información técnica precisa sobre **variedades comerciales de frutas** directamente en terreno.

A diferencia del consumidor general que reconoce una fruta por su nombre común (ej. "cereza", "manzana"), el entorno comercial y productivo exige diferenciar cada **variante específica** (ej. *Santina, Lapins, Regina, Royal Dawn*) evaluando parámetros como:
- Ventana exacta de cosecha.
- Grados Brix (concentración de azúcar).
- Firmeza y acidez.
- Calibre comercial esperado.
- Color de cubrimiento / piel.

---

## 2. El Problema que Resuelve
1. **Falta de conectividad en terreno**: La mayoría de los huertos y campos productivos se encuentran en zonas rurales con poca o nula cobertura celular. Las aplicaciones dependientes de internet fallan en este contexto.
2. **Dispersión técnica**: Las fichas técnicas de variedades suelen estar repartidas en PDFs, manuales de viveros o planillas Excel de difícil consulta rápida bajo el sol o durante la cosecha.
3. **Decisiones de cosecha a destiempo**: Saber qué variedades están en su semana óptima de cosecha requiere cruzar calendarios manualmente.

---

## 3. Características Principales

### 3.1. Navegación Jerárquica Especie ➔ Variedad
- **Nivel Especie**: Agrupa familias frutales (Cerezo, Manzano, Vid de mesa, Carozos, Cítricos).
- **Nivel Variedad**: Detalle de cada clon o cultivar comercial asociado a la especie.

### 3.2. Fichas Técnicas Estandarizadas
Cada ficha contiene:
- Nombre comercial y nombre de registro / obtentor.
- Grados Brix óptimos (rango mín / máx).
- Nivel de acidez y firmeza.
- Calibres comerciales (ej. Jumbo, Super Jumbo, 28mm+).
- Coloración (descripción y referencia visual).
- Origen geográfico / vivero licenciante.

### 3.3. Filtro Dinámico por Ventanas de Cosecha
- Posibilidad de filtrar variedades según la **semana del año actual** o un mes específico.
- Soporte para **Hemisferio Sur** y **Hemisferio Norte** (las temporadas se invierten en 6 meses).

### 3.4. Operación Offline-First
- Todo el catálogo reside en la base de datos local del dispositivo móvil.
- La consulta, búsqueda y filtrado funcionan al 100% sin conexión a internet.

---

## 4. Roles y Permisos

| Capacidad | Usuario en Terreno (Sin login) | Usuario Registrado | Administrador (Web / API) |
| :--- | :---: | :---: | :---: |
| Explorar catálogo de especies y variedades | ✅ | ✅ | ✅ |
| Filtrar por fecha / ventana de cosecha (52 semanas) | ✅ | ✅ | ✅ |
| Búsqueda por texto y parámetros (Brix, calibre) | ✅ | ✅ | ✅ |
| Consultar clima en vivo y Grados Día (GDD) | ✅ | ✅ | ✅ |
| Guardar variedades en Favoritos locales (Drift SQLite) | ✅ | ✅ | ✅ |
| Sincronizar favoritos en la nube entre dispositivos | ❌ | ✅ | ✅ |
| Crear / Editar / Eliminar especies y variedades | ❌ | ❌ | ✅ |
| Subir fotografías directas a Azure Blob Storage | ❌ | ❌ | ✅ |
| Acceso al Portal de Administración Web (React) | ❌ | ❌ | ✅ |
