# Plan de pruebas

## Pruebas funcionales

| ID | Prueba | Resultado esperado |
|---|---|---|
| PF-01 | Abrir la aplicación | Muestra el menú principal |
| PF-02 | Abrir la historia | Permite recorrer cuatro escenas con flechas grandes |
| PF-03 | Abrir selección de niveles | Muestra tres niveles y su estado |
| PF-04 | Intentar abrir un nivel bloqueado | No permite iniciar la partida |
| PF-05 | Iniciar un nivel desbloqueado | Aparece Manzana Mágica animada antes de la pregunta |
| PF-06 | Pulsar Play en la bienvenida | Se cierra la bienvenida y aparece la primera suma |
| PF-07 | Responder correctamente | Suma una estrella y avanza |
| PF-08 | Responder incorrectamente | No resta estrellas y muestra Plátano Sabio |
| PF-09 | Repetir errores | Cambia entre cuatro animaciones y no repite la misma dos veces seguidas |
| PF-10 | Completar una partida | Muestra estrellas y recompensa según reglas |
| PF-11 | Conseguir cuatro estrellas en el nivel disponible | Desbloquea el siguiente nivel |
| PF-12 | Reabrir la aplicación | Conserva el progreso local |
| PF-13 | Cambiar volumen | Guarda música o efectos por separado |
| PF-14 | Borrar progreso con respuesta incorrecta en acceso adulto | No borra datos |
| PF-15 | Borrar progreso con respuesta correcta y confirmación | Reinicia estrellas, mejores puntuaciones, stickers y nivel |
| PF-16 | Usar la app sin datos de voz o TTS instalados | El juego funciona normalmente porque no requiere voz |

## Pruebas técnicas automatizadas

Los casos de `test/logic/` comprueban rangos, cantidad de opciones, respuestas únicas, estrellas, pistas y número de rondas.

Ejecutar desde la raíz del proyecto:

```bash
flutter analyze
flutter test
```

## Pruebas de usabilidad con niños

Realizarlas únicamente con autorización y supervisión de un adulto responsable. No registrar nombres, fotografías ni datos personales. Observar:

- Si identifican el botón Play sin leer una etiqueta.
- Si entienden las flechas de la fruti novela.
- Si reconocen a Manzana Mágica como una bienvenida al comenzar el nivel.
- Si comprenden que deben contar los dos grupos de frutas.
- Si pueden tocar las respuestas sin dificultad.
- Si la animación y los mensajes del Plátano Sabio les ayudan a volver a intentarlo.
- Si los movimientos son agradables y no distraen de la actividad.

Registrar observaciones generales y cambios sugeridos, no información identificable de los niños. No utilizar la prueba como diagnóstico ni afirmar mejora de aprendizaje solo por completar el juego.
