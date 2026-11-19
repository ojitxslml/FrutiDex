# FrutiDex para Flutter

La aplicación guarda el catálogo en SQLite y empaqueta las ilustraciones iniciales en `assets/species`. El catálogo, la búsqueda, los favoritos y el calendario utilizan la base local. Las fotos personalizadas y el clima dependen de los servicios configurados.

Ejecutar `flutter pub get`, `flutter test` y `flutter run` desde este directorio. Para conectar un dispositivo físico, usar `--dart-define=FRUTIDEX_API_URL=https://servidor.example/api`. El emulador Android usa el puerto 5274 del equipo anfitrión.

La [guía principal](../../README.md) describe el arranque del servidor y el administrador.

El explorador presenta una especie destacada y una cuadrícula adaptable. El selector, el calendario y las ventanas regionales muestran banderas incluidas en la aplicación.
