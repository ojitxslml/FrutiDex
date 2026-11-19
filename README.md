# FrutiDex

Catálogo agronómico bilingüe de Juan Pablo Urra (`ojitxslml`), desarrollado como proyecto final de CS50x. FrutiDex reúne especies frutales, variedades comerciales y ventanas de cosecha para consultar en terreno o desde un escritorio.

## Qué se puede consultar

Una especie abre su lista de variedades. Cada ficha reúne origen, descripción, sólidos solubles en grados Brix, calibre y acidez cuando esos datos están disponibles. El calendario permite elegir país y semana para identificar variedades con una ventana de cosecha abierta. Las ventanas que cruzan diciembre continúan en enero. Los rangos son referencias del catálogo y pueden variar con la región y la campaña.

La edición inicial del atlas ilustrado reúne 24 especies, 66 variedades y 331 ventanas de cosecha en 19 países. Cada especie cuenta con una lámina de estilo botánico. Las fotografías de variedades conservan su procedencia y se distinguen las imágenes de referencia de aquellas cuya fuente identifica el cultivar. Una ficha puede quedar sin foto hasta disponer de material apropiado.

## Cómo está organizado

- `frontend/frutidex_app` contiene la aplicación Flutter. Guarda el catálogo en SQLite con Drift para permitir búsquedas, consultas y favoritos locales. La interfaz ofrece español e inglés. La sincronización de fotos y las consultas meteorológicas requieren acceso al servicio correspondiente.
- `frontend/admin_web` contiene el administrador React y TypeScript. Incluye un resumen del catálogo, gestión de especies y variedades, imágenes y un calendario por país. Las cifras del resumen se calculan a partir de las fichas cargadas. El catálogo de respaldo se obtiene del mismo JSON que utiliza la semilla móvil.
- `backend/src` contiene la API de ASP.NET Core, las operaciones de la aplicación, las entidades y la persistencia con Entity Framework Core. SQL Server conserva las fichas. Azure Blob Storage conserva los archivos que se suben desde el administrador.
- `data/global_varieties_catalog.json` conserva la edición inicial del catálogo. Los cambios posteriores realizados desde el administrador se guardan en la base de datos de esa instalación.

## Ejecutar en desarrollo

Desde la raíz del repositorio, con .NET 10 y SQL Server LocalDB disponibles en Windows, iniciar la API en una terminal.

```sh
dotnet run --project backend/src/FrutiDex.Api --launch-profile http
```

El perfil HTTP escucha en `http://localhost:5274`. Para otra instancia de SQL Server, configurar `ConnectionStrings:DefaultConnection`. Para cargar archivos, configurar la conexión de Azure indicada en la guía de arquitectura. Mantener los valores privados en secretos de desarrollo o en la configuración del entorno.

En una segunda terminal, instalar las dependencias del administrador e iniciar Vite.

```sh
cd frontend/admin_web
npm ci
npm run dev
```

Abrir `http://localhost:3000` e iniciar sesión con una cuenta administrativa de la instancia. La opción de subir una imagen acepta un archivo local. La opción de usar una URL acepta una dirección HTTPS. La vista previa permite revisar el resultado antes de guardarlo. El cambio de fotografía no requiere volver a escribir los campos agronómicos de la ficha.

Para ejecutar la aplicación en un emulador Android con Flutter instalado y un dispositivo disponible:

```sh
cd frontend/frutidex_app
flutter pub get
flutter run
```

El emulador accede al servidor del equipo mediante `10.0.2.2:5274`. En un teléfono físico, indicar una dirección accesible con `--dart-define=FRUTIDEX_API_URL=https://servidor.example/api`. Las láminas iniciales se incluyen en la aplicación para su primera consulta sin red. Cuando se sustituye una lámina desde el administrador, Flutter utiliza la nueva imagen al sincronizar.

## Comprobar el proyecto

Desde el directorio de Flutter, ejecutar `flutter analyze` y `flutter test`. Desde el directorio del administrador, ejecutar `npm run build`. En la raíz, `dotnet build backend/FrutiDex.sln` comprueba los proyectos del servidor. Los scripts `scripts/audit_catalog.py` y `scripts/audit_weeks.py` permiten revisar la cobertura geográfica y semanal de los datos.

## Autoría y herramientas

**Juan Pablo Urra es el autor y desarrollador principal de FrutiDex.** El proyecto y sus decisiones de producto son de su autoría. Durante el desarrollo utilizó ChatGPT/Codex y Gemini como herramientas de apoyo para mejorar el apartado visual, resolver funciones complejas y trabajar en las integraciones. En la edición del atlas, Codex asistió en la generación de las ilustraciones, los cambios de interfaz y código, las pruebas y su documentación.

Las guías de arquitectura, datos y alcance están en el [índice de documentación](docs/README.md). La procedencia de las fotografías se detalla en los [créditos de imágenes](docs/IMAGE_CREDITS.md). Las condiciones académicas de referencia se publican en las [instrucciones del proyecto final de CS50x](https://cs50.harvard.edu/x/project/).

### Apariencia

La app móvil y el administrador permiten elegir Sistema, Claro u Oscuro. Cada aplicación guarda la elección en el dispositivo. En el móvil, el selector está en la barra superior del catálogo y el calendario. En el administrador, está en la pantalla de acceso y en la barra superior.
