# Plan de implementación del punto 12: diseño, multimedia y validación

Este plan convierte los pendientes que identificamos para terminar Fruti Sumas en tareas implementables. El documento de la materia pide una aplicación sencilla y atractiva, instrucciones creativas mediante una fruti novela, personajes amigables, sonidos atractivos y pruebas para ajustar dificultad e interfaz. Este plan define cómo producir e integrar esos elementos.

## 1. Principio de diseño para niños de 4 a 6 años

El niño no debe necesitar leer para completar el recorrido principal. La interfaz debe usar:

- Un botón principal de reproducción: grande, verde, con triángulo blanco y contraste amarillo.
- Iconos familiares para volver, consultar la historia y coleccionar premios.
- Una sola acción principal por pantalla.
- Personajes ilustrados y movimientos breves para explicar qué ocurre.
- Frutas grandes y visibles; evitar párrafos largos durante la partida.
- Respuestas grandes y separadas para reducir toques accidentales.
- Colores consistentes: verde = continuar, azul = volver, amarillo = estrella o premio, gris = bloqueado.

No se debe depender exclusivamente del color. Cada acción importante también tendrá una forma o icono distinto y una etiqueta semántica para lectores de pantalla.

## 2. Estado implementado en esta entrega

| Elemento | Estado | Cómo se implementó |
|---|---|---|
| Botón principal de jugar | Implementado | Círculo verde grande con icono Play, borde amarillo y animación al tocar |
| Navegación visual del menú | Implementado | Iconos grandes de historia y premios; ajustes separados |
| Personajes principales | Integrado en menú | Imagen PNG transparente de Manzana Mágica y Plátano Sabio |
| Bienvenida de nivel | Implementada | Manzana Mágica aparece con rebote suave y botón Play |
| Fruti novela | Implementada de forma visual | Cuatro escenas, ilustraciones, flechas grandes y sin voz |
| Selección de niveles | Rediseñada | Frutas, candados y estrellas; texto reducido |
| Retroalimentación por error | Implementada | Plátano Sabio aparece con una de cuatro animaciones y un mensaje general |
| Retroalimentación | Implementada | Mensajes positivos y pista visual después del error |
| Resultado | Rediseñado | Estrellas, premio y navegación visual por iconos |
| Música y efectos opcionales | Pendiente | Se integran cuando se entreguen los MP3 finales |
| Fondos y personajes individuales | Pendiente | Se producirán con el paquete de recursos de la sección 3 |
| Pruebas con niños | Pendiente | Se realizarán con autorización y supervisión de adultos |

La versión actual no utiliza voz, texto a voz ni fruti novela visual automática. La comunicación se realiza mediante imágenes, movimientos, iconos y textos breves de apoyo.

## 3. Paquete de recursos gráficos que debe producir el integrante 2

Los recursos deben conservar un mismo estilo visual: personajes de formas simples, ojos expresivos, contornos legibles, colores cálidos y fondos sin exceso de detalles.

| Recurso | Nombre de archivo sugerido | Formato recomendado | Uso |
|---|---|---|---|
| Manzana Mágica | `manzana_magica.png` | PNG transparente, 1024 × 1024 | Tutorial, juego y felicitaciones |
| Plátano Sabio | `platano_sabio.png` | PNG transparente, 1024 × 1024 | Pistas y tutorial |
| Fondo del menú | `fondo_menu.png` | PNG/JPG, 1080 × 1920 | Menú principal |
| Escena de bienvenida | `escena_01_bienvenida.png` | PNG/JPG, 1080 × 1920 | Fruti novela |
| Escena de suma | `escena_02_suma.png` | PNG/JPG, 1080 × 1920 | Fruti novela |
| Escena de respuesta | `escena_03_responder.png` | PNG/JPG, 1080 × 1920 | Fruti novela |
| Escena de ánimo | `escena_04_animo.png` | PNG/JPG, 1080 × 1920 | Fruti novela |
| Stickers | `sticker_manzana.png`, etc. | PNG transparente, 512 × 512 | Colección y premios |

### Reglas para entregar imágenes

1. No incluir palabras dentro de las imágenes: el texto y la fruti novela visual los controla la aplicación.
2. Dejar margen transparente alrededor de los personajes para evitar que se recorten.
3. Entregar personajes de cuerpo completo y también expresiones básicas: normal, feliz y pensando.
4. No utilizar imágenes descargadas sin licencia compatible. Registrar autoría o fuente de cada recurso.
5. Mantener nombres de archivos en minúsculas, sin espacios ni acentos.

### Integración por el integrante 1

- Copiar PNG a `assets/images/personajes/`, `assets/images/escenarios/` o `assets/images/stickers/`.
- Declarar cada carpeta o archivo en `pubspec.yaml`.
- Reemplazar el `Image.asset` o el emoji provisional por la imagen final.
- Probar en un teléfono real para verificar proporciones, transparencia y legibilidad.

## 4. Música y efectos opcionales

La aplicación no utiliza voz, TTS ni archivos hablados. Se conserva `audioplayers` únicamente para música de fondo y efectos breves. Si los MP3 todavía no están, el juego sigue funcionando.

| Archivo | Uso |
|---|---|
| `musica_menu.mp3` | Música suave del menú, en bucle |
| `sfx_boton.mp3` | Confirmación breve al tocar un control |
| `sfx_acierto.mp3` | Sonido alegre al acertar |
| `sfx_intentar.mp3` | Sonido amable, nunca de castigo |

La música y los efectos tienen controles de volumen separados. Los efectos deben ser breves, suaves y opcionales.

### Integración por el integrante 1

1. Copiar los archivos MP3 a `assets/audio/` con los nombres exactos de la tabla.
2. Probar cada efecto y el control de volumen.
3. Comprobar que la música no continúe después de abandonar la pantalla correspondiente.

## 5. Animaciones

Primera versión: utilizar animaciones nativas de Flutter para mantener la app ligera y evitar dependencias adicionales:

- Personaje: respiración suave o pequeño balanceo.
- Botón Play: reducción breve al presionar.
- Respuesta correcta: estrella que aparece con escala y rebote.
- Sticker nuevo: entrada con escala y rotación leve.
- Cambio de escena: transición corta, sin flashes.

La versión actual utiliza cuatro movimientos nativos de Flutter para Plátano Sabio: brinco, balanceo, pulso y baile lateral. Lottie puede incorporarse después si se necesitan animaciones más complejas.

## 6. Validación de usabilidad y aprendizaje

La persona 2 prepara la sesión y observa; la persona 1 registra fallos técnicos y realiza correcciones. Las pruebas con niños se harán solo con autorización de madre, padre o tutor y supervisión adulta constante.

### Guion de observación

1. Mostrar el menú sin explicar dónde tocar. Observar si identifica el botón Play.
2. Comprobar si puede avanzar en la historia con las flechas.
3. Observar si reconoce la bienvenida de Manzana Mágica al entrar al nivel.
4. Verificar si entiende que debe contar los dos grupos de frutas.
5. Tras una respuesta incorrecta, comprobar si el movimiento y el mensaje del Plátano Sabio le animan a intentarlo otra vez.
6. Preguntar al adulto acompañante si los movimientos son claros y no distraen.

### Qué registrar

- Tarea completada o no completada.
- Dónde necesitó ayuda.
- Si comprendió las instrucciones visuales.
- Si los botones fueron fáciles de tocar.
- Si apareció algún error o cierre inesperado.
- Cambio concreto que se aplicará.

No registrar nombres, fotografías, voz del niño, ubicación ni información personal. No utilizar la prueba como diagnóstico ni afirmar mejora de aprendizaje solo por completar el juego.

## 7. Criterios de aceptación del punto 12

- El recorrido menú → historia → nivel → partida → premio funciona sin leer instrucciones largas.
- El botón principal se distingue inmediatamente y tiene un área táctil amplia.
- Manzana Mágica da la bienvenida al iniciar cualquier nivel.
- Plátano Sabio tiene cuatro variantes de movimiento y mensajes reutilizables.
- El tutorial tiene imágenes claras y una acción por escena.
- La interfaz no presenta desbordamientos en el teléfono Android de prueba.
- Los los efectos de sonido y las imágenes tienen autoría/licencia registrada.
- Hay evidencia de pruebas funcionales y observaciones de usabilidad supervisadas.

## 8. Orden de trabajo entre los dos integrantes

| Orden | Integrante 1: software | Integrante 2: diseño y contenido |
|---|---|---|
| 1 | Integrar navegación visual y bienvenida de nivel | Aprobar paleta, iconos y guion de la fruti novela |
| 2 | Preparar carpetas y puntos de integración de recursos | Entregar personajes y escenas gráficas |
| 3 | Integrar imágenes y animaciones | Entregar personajes, escenas y mensajes de ánimo |
| 4 | Ajustar movimientos, tiempos y efectos | Revisar expresividad, legibilidad y comprensión |
| 5 | Ejecutar pruebas técnicas y corregir | Realizar observación de usabilidad supervisada |
| 6 | Generar APK final | Completar evidencia y documentación |

La entrega se considera terminada cuando se cumplan los criterios de aceptación, no solo cuando las pantallas estén dibujadas.
