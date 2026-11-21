# Arquitectura

## Consulta desde Flutter

La presentación consulta el repositorio local mediante BLoC y Cubit. Drift conserva especies, variedades, traducciones, cosechas y favoritos en SQLite. El catálogo inicial está empaquetado con la aplicación. El idioma cambia la presentación y el país filtra la oferta de cosecha.

Flutter observa la dirección de imagen guardada en cada ficha. Al iniciar o reanudar la aplicación y mientras permanece en primer plano, el repositorio consulta las fotos de la API. Si la dirección coincide con la de una lámina incluida, se muestra el archivo local de `assets/species`. Una foto personalizada se carga desde su dirección. En el atlas móvil, una especie conocida conserva su lámina si la foto personalizada está ausente o no se puede cargar. Una variedad sin fotografía conserva su estado vacío. La actualización local a la versión 5 sustituye las imágenes iniciales de la edición anterior y conserva las direcciones personalizadas.

## Edición desde el administrador

React utiliza Vite para servir la interfaz y redirigir `/api` a `localhost:5274` en desarrollo. `VITE_API_URL` permite seleccionar otra API. El resumen, los filtros y las gráficas utilizan las especies y ventanas cargadas. El JSON inicial también sirve de respaldo para lectura. La navegación se adapta al ancho disponible y el gestor de imágenes permite abrir una ficha con el teclado.

La cuenta administradora puede subir un archivo a `POST /api/media/upload/species` o `POST /api/media/upload/variety`. El servicio devuelve una dirección HTTPS. Para usar una imagen ya alojada, basta con su dirección. En ambos casos el guardado de la ficha utiliza `PUT /api/species/{id}/image` o `PUT /api/varieties/{id}/image`. Cerrar el diálogo descarta la selección pendiente.

## Persistencia y despliegue

La API dirige cada petición a los servicios de aplicación. Los repositorios de infraestructura leen y escriben en SQL Server mediante Entity Framework Core. La carga inicial del servidor se realiza en una base sin especies. Reiniciar una instalación con un catálogo editado conserva las fichas existentes.

Para desarrollo configurar `ConnectionStrings:DefaultConnection` y `AzureBlobStorage:ConnectionString` en la configuración privada del servicio. Los nombres de contenedor se controlan con `AzureBlobStorage:SpeciesContainer` y `AzureBlobStorage:VarietiesContainer`. Las imágenes necesitan una dirección legible por los clientes. Los datos meteorológicos se solicitan a Open-Meteo cuando se consulta la región correspondiente.

## Actualizar la edición inicial

Modificar los datos en `data/global_varieties_catalog.json` y ejecutar `python scripts/generate_full_catalog.py` desde la raíz. El administrador consume ese JSON directamente. Para una nueva edición ilustrada, la dirección de cada lámina debe corresponder exactamente con su archivo WebP y con el registro `species_plates.dart`. Las ediciones ordinarias de fotos desde el administrador solo modifican la ficha en la API.

## Authentication and password recovery

The admin portal validates its saved JWT with `GET /api/auth/me` and requires the Admin role. Configure `Jwt__Key` with a cryptographically random secret of at least 32 bytes. Development generates a temporary signing key when none is configured. Rotating the key signs out existing sessions. Fresh production databases require a provisioned administrator. Rotate any default credentials in databases previously initialized with demo accounts.

Set `Smtp__Host`, `Smtp__Port` (default 587), and `Smtp__From`. Set `Smtp__Username` and `Smtp__Password` when the relay requires authentication. Use a relay that supports STARTTLS and keep secrets outside the repository. For local testing, Development can write messages to an existing private directory set in `Smtp__DevelopmentPickupDirectory`.

From the login screen, select **¿Olvidaste tu contraseña?**, enter your account email, then paste the emailed code and choose a new password. The API accepts `POST /api/auth/forgot-password` with `email` and `POST /api/auth/reset-password` with `token` and `password`. Codes expire after 20 minutes. Changing the password invalidates outstanding codes and JWTs for that account. Persist and protect the ASP.NET Core Data Protection key ring and share it across API replicas so that codes can be redeemed after a restart or on another instance.
