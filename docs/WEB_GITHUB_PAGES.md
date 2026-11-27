# Fruti Sumas Web en GitHub Pages

## Repositorio y URL

- Repositorio: `Diego1012Bv/aplicacionSuma`
- URL prevista: `https://diego1012bv.github.io/aplicacionSuma/`
- Base path: `/aplicacionSuma/` (debe coincidir exactamente con el nombre del repositorio)

## Desarrollo local

```powershell
flutter config --enable-web
flutter pub get
flutter run -d chrome
```

Para una compilación de producción local:

```powershell
flutter build web --release --base-href /aplicacionSuma/
```

La compilación queda en `build/web/`. Flutter documenta que `flutter build web` crea el sitio estático en esa carpeta y que `--base-href` permite alojar la app en un subdirectorio.

## Despliegue automático

El workflow `.github/workflows/deploy-web.yml` se ejecuta con cada push a `main` o manualmente desde Actions. El pipeline:

1. Descarga el repositorio.
2. Instala Flutter 3.50.1 stable.
3. Ejecuta `flutter pub get`, `flutter test` y `flutter analyze`.
4. Compila con `--base-href /aplicacionSuma/`.
5. Sube `build/web` como artefacto de Pages y lo despliega.

En GitHub, configurar **Settings → Pages → Build and deployment → Source: GitHub Actions**.

## Compatibilidad y diferencias respecto a Android

- `shared_preferences` utiliza almacenamiento local del navegador. Los datos no se sincronizan entre navegador, dispositivo ni la versión Android. Si se borran los datos del sitio, puede perderse el progreso Web.
- El primer intento de música en el arranque puede ser bloqueado por las políticas de autoplay del navegador. La app vuelve a intentarlo en la primera interacción del usuario. Es normal que algunos navegadores requieran tocar un control antes de emitir audio.
- El video usa `video_player` y se reproduce silenciado. En Web no se solicita al navegador que gire el dispositivo; se presenta dentro de su relación de aspecto 16:9.
- GitHub Pages sirve recursos estáticos por HTTPS, pero no proporciona backend ni base de datos. La app debe seguir funcionando sin servidor de aplicación.
- La versión Web no debe anunciarse como completamente offline: para abrir el sitio por primera vez hace falta conectividad. Android mantiene su funcionamiento offline actual.

## Verificación manual antes de entregar

- [ ] Abrir el sitio en Chrome de escritorio.
- [ ] Abrir el sitio en Chrome/Samsung Internet en Android.
- [ ] Comprobar que imágenes, música y video cargan bajo `/aplicacionSuma/`.
- [ ] Tocar un control y comprobar que la música puede iniciar después de la interacción.
- [ ] Completar un nivel, reproducir el video, omitirlo y llegar a premios.
- [ ] Reiniciar progreso desde la zona para adultos.
- [ ] Recargar la página y comprobar que el progreso permanece en el mismo navegador.
