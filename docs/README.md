# 📚 FrutiDex — Documentación del Proyecto

Bienvenido al centro de documentación técnica y funcional de **FrutiDex**.

## 📑 Índice de Documentos

1. [**Especificación del Proyecto (PROJECT_SPEC.md)**](./PROJECT_SPEC.md)
   - Propósito, necesidad agronómica en la agroexportación y características clave.
   - Roles de usuario (anónimo en terreno, registrado, administrador) y capacidades.

2. [**Arquitectura del Sistema (ARCHITECTURE.md)**](./ARCHITECTURE.md)
   - Clean Architecture explicada para Mobile (Flutter + BLoC + Drift SQLite), Web Admin (React 19 + TypeScript + Vite) y Backend (.NET 10 Core).
   - Regla de dependencias, almacenamiento en Azure Blob Storage, Azure Key Vault y estrategia offline-first.

3. [**Modelo de Datos y Base de Datos (DATABASE.md)**](./DATABASE.md)
   - Diagrama Entidad-Relación (ERD) completo.
   - Diccionario de tablas y campos (`Species`, `Varieties`, `HarvestWindows`, `Users`, `Favorites`).
   - Mapeo y tablas compiladas para Drift Database (SQLite) en el cliente móvil.

4. [**Plan de Desarrollo y Roadmap (ROADMAP.md)**](./ROADMAP.md)
   - Fases de implementación: Fase 1 (MVP CS50 Offline), Fase 2 (Backend .NET & React Admin), Fase 3 (Azure Blobs & Key Vault).
   - Checklist integral del estado del proyecto.
