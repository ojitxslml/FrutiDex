# 🗺️ FrutiDex — Plan de Desarrollo y Roadmap

Este documento define las etapas del proyecto, priorizando la entrega del **Proyecto Final de CS50** con una base sólida y extensible.

---

## 🎯 Enfoque Estratégico

Para cumplir los requisitos de CS50 de manera excelente sin dispersar esfuerzos, el proyecto se divide en fases claras:

```
[ Fase 1: MVP CS50 ] ➔ [ Fase 2: Backend .NET ] ➔ [ Fase 3: Cloud & Sync ]
  (Mobile 100% Offline)      (API REST & BD)            (Azure & Sincronización)
```

---

## 🟢 Fase 1: MVP CS50 (Enfoque Actual)
**Objetivo**: Entregar una aplicación móvil nativa funcional, atractiva y de alta calidad técnica con funcionamiento 100% offline.

- [ ] **1. Capa de Dominio (Flutter)**:
  - Crear entidades puras: `Species`, `Variety`, `HarvestWindow`.
  - Definir contratos de repositorio: `ISpeciesRepository`, `IVarietyRepository`.
- [ ] **2. Capa de Datos (Isar DB)**:
  - Definir esquemas Isar (`@collection`).
  - Implementar precarga de datos iniciales (*Seed Data* con variedades reales de cerezas, manzanas, uvas).
  - Implementar métodos de búsqueda y filtrado por ventana de cosecha.
- [ ] **3. Capa de Presentación (BLoC + UI)**:
  - Implementar `SpeciesBloc`, `VarietyBloc`, `HarvestCalendarBloc`.
  - Pantalla principal: Catálogo por Especies con buscador.
  - Pantalla de lista de Variedades por Especie.
  - Pantalla de Ficha Técnica detallada con métricas visuales (Brix, acidez, colores).
  - Pantalla de "Ventanas de Cosecha" (¿Qué se cosecha hoy?).
  - Sistema local de Favoritos (sin necesidad de login).
- [ ] **4. Entregables CS50**:
  - `README.md` completo con descripción, justificación y guía de instalación.
  - Video demostrativo de 3 minutos en YouTube.

---

## 🔵 Fase 2: Backend y Gestión de Catálogo (.NET Core)
**Objetivo**: Desarrollar el sistema administrativo y la API para actualizar el catálogo desde la nube.

- [ ] **1. Dominio y Aplicación (.NET)**:
  - Modelar entidades `Species`, `Variety`, `HarvestWindow`, `User`.
  - Crear DTOs y validadores con FluentValidation.
- [ ] **2. Infraestructura y Base de Datos**:
  - Configurar `AppDbContext` con Entity Framework Core (SQL Server / LocalDB).
  - Crear migraciones iniciales de base de datos.
  - Implementar autenticación JWT y roles (`admin`, `user`).
- [ ] **3. API Endpoints**:
  - Endpoints públicos de lectura: `GET /api/species`, `GET /api/varieties`.
  - Endpoints protegidos para administradores: `POST/PUT/DELETE`.
  - Endpoint de sincronización diferencial basado en `updated_at`.

---

## 🟠 Fase 3: Despliegue en la Nube y Sincronización Automática
**Objetivo**: Conectar el cliente móvil con el backend en producción.

- [ ] Despliegue de la API en Azure App Services / Container Apps.
- [ ] Base de datos Azure SQL Database.
- [ ] Implementar cliente HTTP en Flutter (`Dio` / `http`) en la capa `data/datasources/remote`.
- [ ] Mecanismo de sincronización en segundo plano cuando el teléfono detecte conexión a internet.

# Checklist made with copilot