/// Escena visual de la fruti novela que explica cómo jugar.
class EscenaFrutiNovela {
  const EscenaFrutiNovela({
    required this.personaje,
    required this.titulo,
    required this.texto,
    required this.ilustracion,
  });

  final String personaje;
  final String titulo;
  final String texto;
  final String ilustracion;
}

const escenasFrutiNovela = [
  EscenaFrutiNovela(
    personaje: '🍎',
    titulo: 'Bienvenida',
    texto: '¡Hola! Soy Manzana Mágica. Vamos a juntar frutas y contarlas para aprender a sumar.',
    ilustracion: '🍎✨',
  ),
  EscenaFrutiNovela(
    personaje: '🍎',
    titulo: 'Cómo se suma',
    texto: 'Mira: aquí hay dos manzanas y aquí llega una más. ¡Ahora contamos todas!',
    ilustracion: '🍎🍎 + 🍎',
  ),
  EscenaFrutiNovela(
    personaje: '🍎',
    titulo: 'Cómo responder',
    texto: 'Mira los grupos, cuenta todas las frutas y toca el número que muestra cuántas hay.',
    ilustracion: '👆 3',
  ),
  EscenaFrutiNovela(
    personaje: '🍌',
    titulo: 'Si me equivoco',
    texto: 'Soy Plátano Sabio. No pasa nada si te equivocas. ¡Puedes volver a intentarlo!',
    ilustracion: '🍌💛',
  ),
];
