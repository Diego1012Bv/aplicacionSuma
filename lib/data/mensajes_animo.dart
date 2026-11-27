import 'dart:math';

/// Mensajes breves y reutilizables para cualquier momento en que el niño
/// necesite ánimo. Ninguno menciona una operación o respuesta específica.
const mensajesAnimo = <String>[
  '¡Tú puedes! ¡Vamos otra vez!',
  '¡No te rindas! Cada intento te ayuda a aprender.',
  '¡Con calma! Tú puedes lograrlo.',
  '¡Muy bien por intentarlo! ¡Sigue así!',
];

/// Elige una animación distinta a la anterior para evitar repeticiones seguidas.
class SelectorAnimo {
  SelectorAnimo({Random? random}) : _random = random ?? Random();

  final Random _random;
  int? _anterior;

  int siguiente() {
    if (mensajesAnimo.length == 1) return 0;
    var candidato = _random.nextInt(mensajesAnimo.length);
    while (candidato == _anterior) {
      candidato = _random.nextInt(mensajesAnimo.length);
    }
    _anterior = candidato;
    return candidato;
  }
}
