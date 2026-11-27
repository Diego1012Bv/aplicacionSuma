import 'dart:math';

import 'generador_de_sumas.dart';
import 'suma.dart';

/// Controla una partida de cinco rondas del mismo nivel.
class Partida {
  Partida({required this.nivel, GeneradorDeSumas? generador})
      : _generador = generador ?? GeneradorDeSumas() {
    if (nivel < 1 || nivel > GeneradorDeSumas.nivelMaximo) {
      throw ArgumentError.value(nivel, 'nivel', 'Nivel fuera de rango.');
    }
  }

  static const rondasPorNivel = 5;
  static const frutas = ['🍎', '🍌', '🍓', '🍇', '🍊'];

  final int nivel;
  final GeneradorDeSumas _generador;
  final Random _random = Random();

  int rondaActual = 1;
  int estrellas = 0;
  int intentos = 0;

  late Suma sumaActual;
  late List<int> opciones;
  late String fruta;

  void nuevaRonda() {
    sumaActual = _generador.generar(nivel);
    opciones = _generador.opciones(sumaActual, nivel);
    fruta = frutas[_random.nextInt(frutas.length)];
    intentos = 0;
  }

  /// Una respuesta equivocada no resta estrellas.
  bool responder(int valor) {
    if (sumaActual.esCorrecta(valor)) {
      estrellas++;
      return true;
    }
    intentos++;
    return false;
  }

  bool avanzar() {
    if (rondaActual >= rondasPorNivel) return false;
    rondaActual++;
    nuevaRonda();
    return true;
  }

  /// Se ofrece una ayuda pedagógica desde el primer error en cualquier nivel.
  bool get mostrarPista => intentos >= 1;
}
