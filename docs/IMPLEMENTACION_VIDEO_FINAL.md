# Implementación del video de cierre de nivel

## Flujo

1. El jugador responde correctamente la última suma.
2. `GameScreen._terminar()` registra primero estrellas, sticker y desbloqueo con `ProgressService`.
3. Se abre `VideoFinalScreen`, que muestra `assets/videos/cierre_nivel.mp4` una sola vez.
4. El clip se reproduce en horizontal y en silencio.
5. Al finalizar, `VideoFinalScreen` navega a `PremioScreen`.
6. El botón de saltar permite ir directamente a los premios sin perder el resultado guardado.

## Archivos modificados

- `pubspec.yaml`: añade `video_player: ^2.14.1` y registra `assets/videos/`.
- `lib/screens/game_screen.dart`: sustituye la navegación directa a premios por `VideoFinalScreen`.
- `lib/screens/video_final_screen.dart`: inicializa, reproduce, detecta el fin, maneja errores, permite omitir y restaura la orientación vertical.
- `assets/videos/cierre_nivel.mp4`: video de 30 segundos.

## Compatibilidad Android

La versión 2.14.1 de `video_player` requiere Flutter 3.41 / Dart 3.11 como mínimo y Android API 24 o superior. El entorno utilizado para este proyecto es Flutter 3.50.1 / Dart 3.14, por lo que cumple el requisito de Flutter/Dart. Comprueba que `android/app/build.gradle.kts` declare `minSdk = 24` o una configuración equivalente con un valor final no inferior a 24.

## Comandos de comprobación

Desde la raíz del proyecto:

```powershell
flutter clean
flutter pub get
flutter analyze
flutter test
flutter run
```

## Pruebas manuales

1. Terminar un nivel: confirmar que el video inicia automáticamente.
2. Dejar correr el clip: debe navegar a premios al completar los 30 segundos.
3. Omitir el video: debe navegar a premios inmediatamente.
4. Confirmar que estrellas, sticker y nivel desbloqueado aparecen correctamente en `PremioScreen`.
5. Volver al menú: la aplicación debe regresar a orientación vertical.
6. Simular que el asset no carga: debe aparecer un botón para continuar a premios sin perder datos.
