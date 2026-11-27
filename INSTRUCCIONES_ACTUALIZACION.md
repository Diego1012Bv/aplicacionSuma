# Cómo aplicar esta actualización a tu proyecto actual

Esta versión mantiene la experiencia sin voz y agrega música instrumental de fondo discreta, además de las animaciones de Manzana Mágica y Plátano Sabio.

1. Haz una copia de seguridad de tu carpeta `fruti_sumas`.
2. Extrae el ZIP en una carpeta temporal.
3. Reemplaza `lib`, `test`, `docs` y `assets` por las carpetas incluidas.
4. Reemplaza `pubspec.yaml`.
5. Conserva tu carpeta `android/` y los ajustes que ya configuraste.
6. Desde la raíz del proyecto ejecuta:

```powershell
flutter pub get
flutter analyze
flutter test
flutter run
```

## Cambios principales

- Se eliminó `flutter_tts` y todo el servicio de narración.
- El menú conserva el botón Play e iconos; el acceso al tutorial usa un libro, no audífonos.
- La historia se presenta con imágenes y flechas, sin botones de altavoz.
- Al entrar a cualquier nivel aparece Manzana Mágica animada y un botón Play grande.
- Al responder incorrectamente aparece Plátano Sabio con una de cuatro animaciones de Flutter y un mensaje genérico. La misma variante no se repite dos veces seguidas.
- Se incluye `assets/audio/musica_fondo.mp3`, una pista instrumental original de aproximadamente 49 segundos que se reproduce en bucle.
- La música inicia al entrar al menú, continúa entre las pantallas normales y se pausa durante el video final silencioso.
- El volumen inicial de la música es 20%; los ajustes controlan música y efectos por separado.
- Se conserva `audioplayers` para música y efectos opcionales.

## Personajes

- `assets/images/personajes/manzana_magica.png`: bienvenida al iniciar el nivel.
- `assets/images/personajes/platano_sabio.png`: ánimo al equivocarse.
- `lib/widgets/mascota_animada.dart`: cuatro movimientos del Plátano Sabio.
- `lib/widgets/bienvenida_nivel.dart`: bienvenida animada de Manzana Mágica.
- `lib/widgets/animo_platano.dart`: tarjeta reutilizable de ánimo.

La carpeta `assets/audio/` incluye la música de fondo. Los archivos de efectos (`sfx_boton.mp3`, `sfx_acierto.mp3`, `sfx_intentar.mp3`) siguen siendo opcionales; la aplicación funciona sin ellos.


## Actualización 0.4.0: video de cierre

Esta actualización requiere Dart 3.12 / Flutter 3.41 o superior. Agrega `video_player`, la carpeta `assets/videos/` y `lib/screens/video_final_screen.dart`. Reemplaza `lib/`, `assets/`, `docs/` y `pubspec.yaml` por las carpetas incluidas en este ZIP; conserva tu carpeta `android/`. Ejecuta `flutter clean`, `flutter pub get`, `flutter analyze`, `flutter test` y `flutter run`.

Antes de compilar, revisa que el `minSdk` efectivo en `android/app/build.gradle.kts` sea 24 o superior. Si el proyecto usa un `flutter.minSdkVersion` inferior, cambia únicamente el valor `minSdk` a 24.


## Actualización 0.5.0: música de fondo

Incluye `assets/audio/musica_fondo.mp3` y actualiza `AudioService` para mantener una sola pista instrumental en bucle a volumen inicial del 20%. La música continúa entre menú, historia, colección, ajustes, selección de niveles, juego y premios; se detiene durante el video final silencioso y se reanuda en premios. Reemplaza `lib/`, `assets/`, `docs/`, `test/`, `README.md`, `INSTRUCCIONES_ACTUALIZACION.md` y `pubspec.yaml`; conserva tu carpeta `android/`. Ejecuta `flutter clean`, `flutter pub get`, `flutter analyze`, `flutter test` y `flutter run`.


## Actualización 0.6.0: compatibilidad Web y GitHub Pages

Esta actualización agrega el directorio `web/`, los íconos web y `.github/workflows/deploy-web.yml`. También evita solicitar cambios de orientación al navegador y reintenta la música después de la primera interacción del usuario. El diálogo de zona para adultos ahora administra su propio `TextEditingController` para evitar destruirlo mientras Flutter desmonta el `TextField`.

### Aplicar la actualización

1. Haz una copia de seguridad del proyecto.
2. Copia sobre tu repositorio las carpetas y archivos incluidos en este paquete, incluyendo los directorios ocultos `.github/` y `web/`.
3. Conserva `android/`, `.gitignore` y tu configuración Gradle existente.
4. No reemplaces `pubspec.lock`; ejecuta `flutter pub get` para actualizarlo según el `pubspec.yaml`.
5. Ejecuta:

```powershell
flutter clean
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

### Publicar

Haz commit y push a `main`. En GitHub, entra a **Settings → Pages** y configura **Source: GitHub Actions**. El workflow incluido compila con Flutter 3.50.1, ejecuta las pruebas y el análisis estático, genera la Web con `--base-href /aplicacionSuma/` y la despliega.

La URL esperada es: `https://diego1012bv.github.io/aplicacionSuma/`.

La primera compilación y publicación no se hace desde esta actualización local; GitHub Actions la realizará después de que los archivos lleguen a `main` y Pages quede configurado.
