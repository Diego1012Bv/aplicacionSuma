import 'dart:math';

import '../data/niveles.dart';
import 'suma.dart';

/// Genera operaciones y opciones de respuesta según la configuración del nivel.
class GeneradorDeSumas {
  GeneradorDeSumas({Random? random}) : _random = random ?? Random();

  final Random _random;

  static const nivelMaximo = 3;

  int maxResultado(int nivel) => obtenerNivel(nivel).maxResultado;

  int cantidadOpciones(int nivel) => obtenerNivel(nivel).cantidadOpciones;

  Suma generar(int nivel) {
    if (nivel < 1 || nivel > nivelMaximo) {
      throw ArgumentError.value(nivel, 'nivel', 'El nivel debe estar entre 1 y $nivelMaximo.');
    }

    final maximo = maxResultado(nivel);
    final resultado = 2 + _random.nextInt(maximo - 1);
    final a = 1 + _random.nextInt(resultado - 1);
    final b = resultado - a;
    return Suma(a, b);
  }

  /// Devuelve una lista sin opciones repetidas y con la respuesta correcta.
  List<int> opciones(Suma suma, int nivel) {
    final maximo = maxResultado(nivel);
    final cantidad = cantidadOpciones(nivel);
    final distractores = <int>[
      for (var numero = 2; numero <= maximo; numero++)
        if (numero != suma.resultado) numero,
    ]..shuffle(_random);

    final lista = <int>[suma.resultado, ...distractores.take(cantidad - 1)]
      ..shuffle(_random);
    return lista;
  }
}
