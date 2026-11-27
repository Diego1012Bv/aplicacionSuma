# Implementación de música de fondo — Fruti Sumas 0.5.0+5

## Objetivo

Acompañar la experiencia con música instrumental alegre y tranquila, perceptible pero discreta, sin competir con los ejercicios ni con la retroalimentación visual.

## Recurso incluido

- Ruta: `assets/audio/musica_fondo.mp3`
- Duración: aproximadamente 49 segundos.
- Formato: MP3 estéreo, 44.1 kHz, 128 kb/s.
- Estilo: instrumental original, suave, con timbres tipo kalimba/marimba y acompañamiento armónico cálido.
- Uso: reproducción en bucle.
- Narración: no contiene voz ni TTS.

La pista se creó específicamente para este proyecto mediante síntesis de audio original; no se basa en una canción comercial.

## Comportamiento

- La música inicia al entrar al menú.
- Continúa al abrir historia, colección, ajustes, selección de niveles y juego.
- Se pausa mientras se reproduce el video final, que permanece sin audio.
- Se reanuda al entrar a la pantalla de premios o al volver a la aplicación.
- Si el usuario baja el control de música a cero, se detiene. Al subirlo nuevamente, vuelve a reproducirse.
- Los efectos mantienen un control de volumen independiente.

## Volumen

El valor predeterminado de `volumenMusica` se cambió de 0.5 a 0.20 (20%). Al actualizar desde la versión anterior, el antiguo valor predeterminado de 0.50 se migra una sola vez a 0.20. Los valores personalizados distintos de 0.50 se conservan.

## Archivos principales

- `lib/services/audio_service.dart`: inicializa el reproductor, configura el bucle, aplica volumen y detiene/reanuda la música.
- `lib/services/progress_service.dart`: conserva la preferencia de música y efectos.
- `lib/screens/menu_screen.dart`: inicia la música y permite que continúe entre pantallas normales.
- `lib/screens/video_final_screen.dart`: detiene la música para el clip silencioso.
- `lib/screens/premio_screen.dart`: reanuda la música al terminar u omitir el video.
- `pubspec.yaml`: declara `assets/audio/` como carpeta de recursos.

## Pruebas manuales recomendadas

1. Abrir la app y confirmar que la música inicia suavemente en el menú.
2. Navegar a historia, colección, ajustes, niveles y juego: la pista debe continuar sin reiniciarse en cada transición.
3. Bajar el volumen a cero: la música debe detenerse.
4. Subir el volumen: la música debe reanudarse.
5. Terminar un nivel: la música debe detenerse antes del video.
6. Dejar terminar el video y luego omitirlo en otra partida: en ambos casos debe escucharse de nuevo en la pantalla de premios.
7. Cerrar y volver a abrir la app: el volumen elegido debe conservarse.
