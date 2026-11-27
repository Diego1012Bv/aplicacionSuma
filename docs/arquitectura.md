# Arquitectura de software

## 1. Decisión tecnológica

- Aplicación móvil: Flutter.
- Lenguaje: Dart.
- Persistencia local: SharedPreferences.
- Música instrumental de fondo y efectos opcionales: audioplayers.
- Animaciones: `AnimationController`, `AnimatedBuilder`, `Transform` y transiciones nativas de Flutter.
- Plataforma objetivo inicial: Android.

No se utiliza backend ni base de datos remota porque el alcance actual no requiere cuentas, sincronización ni consulta de datos externos. No se utiliza voz, TTS ni narración automática.

## 2. Capas y responsabilidades

```text
Presentación (screens/ y widgets/)
        |
        v
Lógica de juego (logic/)
        |
        v
Servicios (services/)
        |
        v
Almacenamiento local del dispositivo
```

### Presentación

- `MenuScreen`: punto de entrada y Play principal.
- `InstruccionesScreen`: presenta la fruti novela visual.
- `LevelSelectionScreen`: permite elegir niveles desbloqueados.
- `GameScreen`: presenta operaciones y recibe respuestas.
- `PremioScreen`: muestra el resultado y recompensas.
- `CollectionScreen`: muestra stickers obtenidos.
- `SettingsScreen`: configura música, efectos y reinicio protegido.

### Lógica

- `Suma`: representa dos sumandos y su resultado.
- `GeneradorDeSumas`: crea operaciones y opciones.
- `Partida`: controla las cinco rondas, intentos y estrellas.
- `data/niveles.dart`: define límites y objetivos de cada nivel.
- `data/mensajes_animo.dart`: contiene cuatro mensajes genéricos y un selector que evita repetir la última variante.

### Widgets de personajes

- `BienvenidaNivel`: aparece al entrar a cualquier nivel, anima a Manzana Mágica y espera el toque en Play.
- `AnimoPlatano`: muestra Plátano Sabio y el mensaje de ánimo elegido tras una respuesta incorrecta.
- `MascotaAnimada`: aplica cuatro movimientos distintos al personaje: brinco, balanceo, pulso y baile lateral.
- `Personaje`: muestra las ilustraciones individuales en la fruti novela y en el juego.

### Servicios

- `ProgressService`: persiste nivel desbloqueado, estrellas, mejores puntuaciones, stickers y volúmenes.
- `AudioService`: mantiene música instrumental en bucle a volumen discreto y reproduce efectos breves; pausa la música durante el video final silencioso.

## 3. Flujo de una partida

```text
Menú
  -> Selección de nivel
  -> Bienvenida animada de Manzana Mágica
  -> El niño toca Play
  -> Crear Partida
  -> Generar suma y opciones
  -> Mostrar grupos de frutas
  -> Recibir respuesta
       | correcta: sumar estrella, celebrar y avanzar
       | incorrecta: mostrar Plátano Sabio con una de 4 animaciones
  -> ¿Quedan rondas?
       | sí: generar la siguiente suma
       | no: registrar progreso
  -> Pantalla de premio
```

## 4. Persistencia

Las claves locales principales son:

- `nivelActual`: nivel más alto desbloqueado.
- `estrellasTotales`: suma histórica de estrellas.
- `stickers`: identificadores de stickers obtenidos.
- `mejoresPuntuaciones`: mejor resultado por nivel.
- `volumenMusica`: volumen de música entre 0 y 1; valor inicial 0.20 (20%).
- `volumenEfectos`: volumen de efectos entre 0 y 1.

Para conservar las preferencias de instalaciones anteriores, el servicio lee `volumenVoz` como valor de respaldo una sola vez y luego lo migra a `volumenEfectos`. No se reproduce ni configura voz.

## 5. Mensajes y retroalimentación

Los mensajes del Plátano Sabio son genéricos y no dependen del ejercicio: «¡Tú puedes! ¡Vamos otra vez!», «¡No te rindas! Cada intento te ayuda a aprender», «¡Con calma! Tú puedes lograrlo» y «¡Muy bien por intentarlo! ¡Sigue así!». El selector evita repetir el mismo mensaje dos veces consecutivas.

## 6. Módulos y responsables sugeridos

| Módulo | Responsable principal | Colaboración |
|---|---|---|
| Lógica, navegación y almacenamiento | Desarrollo móvil | Ambos revisan criterios |
| Historia, personajes y guion | Diseño y contenido | Desarrollo integra |
| Niveles y progresión educativa | Diseño y contenido | Desarrollo implementa reglas |
| Ilustraciones y stickers | Diseño y contenido | Desarrollo integra |
| Animaciones y efectos | Desarrollo móvil | Diseño revisa la intención visual |
| Pruebas técnicas | Desarrollo móvil | Diseño participa |
| Pruebas de comprensión y usabilidad | Diseño y contenido | Ambos observan |
