# Fruti Sumas

**Versión:** 0.6.0+6

Aplicación educativa móvil en Flutter para niños de 4 a 6 años. Enseña sumas básicas mediante grupos de frutas, personajes humanoides, niveles y recompensas visuales.

## Enfoque de diseño

La experiencia principal no depende de leer ni de escuchar instrucciones habladas:

- Menú con botón Play verde grande y muy visible.
- Accesos con iconos para ver la historia y abrir los premios.
- Fruti novela visual con personajes, ilustraciones y flechas grandes.
- Al iniciar cada nivel, Manzana Mágica aparece animada y da la bienvenida.
- Al equivocarse, Plátano Sabio muestra una de cuatro animaciones y un mensaje general de ánimo.
- Música y efectos opcionales; no hay voz, TTS ni narración automática.

## Tecnologías

- Flutter y Dart.
- `shared_preferences` para guardar el progreso local.
- `audioplayers` para música y efectos opcionales.
- `AnimationController` y widgets de Flutter para animar a los personajes, sin paquete de animación adicional.

## Preparación

Desde la raíz del proyecto:

```powershell
flutter pub get
flutter analyze
flutter test
flutter run
```

## Estructura principal

```text
lib/
├── data/        # historia, niveles y mensajes de ánimo
├── logic/       # generación de sumas y control de partidas
├── screens/     # menú, historia, niveles, juego, premios y ajustes
├── services/    # música, efectos y progreso local
└── widgets/     # bienvenida, mascotas animadas y controles reutilizables

assets/
├── images/personajes/ # Manzana Mágica y Plátano Sabio
├── audio/             # música y efectos opcionales
└── animations/        # reservado para animaciones futuras

docs/                  # requerimientos, arquitectura, guion y pruebas
```

## Audio (versión 0.5.0+5)

Se eliminó `flutter_tts` y todo el código de narración. Se incluye una pista instrumental original de fondo (`assets/audio/musica_fondo.mp3`) de aproximadamente 49 segundos, reproducida en bucle a un volumen inicial discreto del 20%. La música continúa entre el menú, historia, selección de niveles, juego y premios; se pausa mientras se reproduce el video final, que permanece silencioso. El adulto puede ajustar o silenciar música y efectos por separado. Los efectos MP3 son opcionales y la app funciona aunque no estén presentes.

## Personajes

Consulta `docs/personajes_y_feedback.md` para ver cómo funciona la bienvenida por nivel, las cuatro variantes animadas de Plátano Sabio y sus mensajes reutilizables.

## Persistencia

El progreso se conserva localmente con `SharedPreferences`. No hace falta cuenta, servidor ni conexión a Internet para jugar.


## Video de cierre (versión 0.4.0)

Al terminar cada nivel, se guardan primero los resultados y después se reproduce el video `assets/videos/cierre_nivel.mp4` (30 segundos). El video aparece en horizontal, sin audio, se puede omitir y al terminar lleva a la pantalla de premios. Consulta `docs/IMPLEMENTACION_VIDEO_FINAL.md`.


## Versión Web y GitHub Pages (0.6.0+6)

Fruti Sumas también puede ejecutarse en navegadores compatibles. La configuración web está en `web/` y el flujo de GitHub Actions está en `.github/workflows/deploy-web.yml`.

### Probar localmente en Chrome

```powershell
flutter config --enable-web
flutter pub get
flutter run -d chrome
```

### Compilar localmente para GitHub Pages

El repositorio se publica bajo el subdirectorio `/aplicacionSuma/`, por lo que el `base-href` debe conservar ese nombre:

```powershell
flutter build web --release --base-href /aplicacionSuma/
```

La salida queda en `build/web/`.

### Publicación automática

1. Sube estos cambios a la rama `main`.
2. En GitHub abre **Settings → Pages**.
3. En **Build and deployment → Source**, selecciona **GitHub Actions**.
4. Abre **Actions** y comprueba que el flujo **Build and deploy Fruti Sumas Web** termine correctamente.
5. La dirección del proyecto será `https://diego1012bv.github.io/aplicacionSuma/`.

Cada push posterior a `main` volverá a compilar y publicar la Web automáticamente.

### Diferencias entre Android y Web

- Android mantiene la orientación vertical y gira a horizontal para reproducir el video final. En Web la orientación la controla el navegador; el video 16:9 se ajusta dentro de la ventana.
- Los navegadores pueden bloquear el audio automático hasta que la persona toque la pantalla. La app vuelve a intentar iniciar la música al primer toque del usuario.
- `SharedPreferences` guarda el progreso en el almacenamiento local del navegador. Ese progreso es independiente del Android, del navegador y del dispositivo; borrar los datos del sitio puede eliminarlo.
- La versión Web alojada en GitHub Pages necesita Internet para cargarse y descargar sus recursos. No debe describirse como 100% offline; la versión Android conserva el uso local sin conexión.
- El video de cierre está silenciado y puede omitirse, igual que en Android.
