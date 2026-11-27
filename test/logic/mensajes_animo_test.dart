import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:fruti_sumas/data/mensajes_animo.dart';

void main() {
  group('SelectorAnimo', () {
    test('contiene cuatro mensajes reutilizables', () {
      expect(mensajesAnimo, hasLength(4));
      expect(mensajesAnimo.every((mensaje) => mensaje.trim().isNotEmpty), isTrue);
    });

    test('no repite la misma variante en dos selecciones seguidas', () {
      final selector = SelectorAnimo(random: Random(7));
      int? anterior;

      for (var intento = 0; intento < 30; intento++) {
        final actual = selector.siguiente();
        expect(actual, greaterThanOrEqualTo(0));
        expect(actual, lessThan(4));
        if (anterior != null) expect(actual == anterior, isFalse);
        anterior = actual;
      }
    });
  });
}
