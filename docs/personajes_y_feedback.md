# Personajes y retroalimentación visual

## Manzana Mágica: bienvenida al nivel
Al abrir cualquier nivel, la partida muestra primero una tarjeta a pantalla completa. Manzana Mágica aparece con un movimiento suave de rebote y bienvenida. El niño inicia tocando un botón verde grande con el icono universal de Play. No se reproduce voz.

## Plátano Sabio: ánimo cuando hay un error
Cuando el niño selecciona una respuesta incorrecta, la pantalla muestra al Plátano Sabio y uno de cuatro movimientos: salto, balanceo, pulso o pequeño baile lateral. El selector evita repetir la misma variante dos veces seguidas. Tras 1.8 segundos, el niño puede volver a responder.

Mensajes generales:
1. «¡Tú puedes! ¡Vamos otra vez!»
2. «¡No te rindas! Cada intento te ayuda a aprender.»
3. «¡Con calma! Tú puedes lograrlo.»
4. «¡Muy bien por intentarlo! ¡Sigue así!»

Son frases reutilizables porque no nombran una suma, una pantalla ni una respuesta específica.

## Audio
Se elimina `flutter_tts`, la narración automática y los controles de voz. Se conserva `audioplayers` únicamente para música de fondo y efectos opcionales.
