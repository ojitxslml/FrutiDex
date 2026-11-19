# Modelo de datos de FrutiDex

SQL Server conserva el catálogo editable y las cuentas. La aplicación Flutter guarda su propia copia del catálogo en SQLite para consultarla en terreno.

## Relaciones en el servidor

```mermaid
erDiagram
    Species ||--o{ SpeciesTranslations : tiene
    Species ||--o{ Varieties : agrupa
    Varieties ||--o{ VarietyTranslations : tiene
    Varieties ||--o{ HarvestWindows : ofrece
    Users ||--o{ Favorites : guarda
    Varieties ||--o{ Favorites : figura_en
```

| Entidad | Datos principales |
| --- | --- |
| Especie | Nombre científico, identificador visual y dirección de imagen. El nombre común y la descripción se guardan por idioma. |
| Variedad | Especie, nombre comercial, origen, grados Brix, calibre, acidez, color e imagen. Los textos descriptivos se traducen por separado. |
| Ventana de cosecha | Variedad, país, región, hemisferio y semanas de inicio y fin. Las semanas se numeran del 1 al 52. |
| Usuario | Correo único, nombre visible, rol y contraseña almacenada como hash. |
| Favorito | Relación entre una cuenta y una variedad del catálogo. |

Una especie con variedades asociadas tiene restringida su eliminación. Las entidades y sus reglas de persistencia se encuentran en `backend/src/FrutiDex.Domain/Entities` y `backend/src/FrutiDex.Infrastructure/Configurations`.

## Consulta local en Flutter

Drift conserva seis tablas en el dispositivo. `species` y `varieties` contienen las fichas. `species_translations` y `variety_translations` guardan los textos por idioma. `harvest_windows` registra las ventanas regionales. `local_favorites` permite guardar una variedad en el teléfono sin iniciar sesión.

Cuando el inicio de la cosecha es anterior al fin, se seleccionan las semanas comprendidas entre ambos límites. Cuando el inicio es posterior al fin, la cosecha abarca el cambio de año. Por ejemplo, una ventana de la semana 50 a la 4 incluye la semana 2. Ambos límites están incluidos.

## Imágenes y actualizaciones

Cada ficha guarda una sola dirección de imagen. El archivo se aloja en Azure o en el servidor indicado por una URL HTTPS. Las 24 láminas iniciales también se incluyen en Flutter. Una coincidencia exacta entre la dirección guardada y la de la lámina permite mostrarla sin red. Las variedades conservan sus fotografías o el estado sin imagen.

La migración local a la versión 5 reconoce las direcciones de la edición anterior antes de sustituirlas. Conserva las fotos personalizadas. Actualizar una imagen mantiene los datos agronómicos y los favoritos de la ficha.


En instalaciones antiguas con imágenes ausentes o inaccesibles, Flutter identifica la lámina por el nombre científico y el icono de la especie. Una especie nueva que comparta solo el icono conserva su propio estado de imagen.
