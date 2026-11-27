import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:fruti_sumas/logic/generador_de_sumas.dart';

void main() {
  group('GeneradorDeSumas', () {
    test('el nivel 1 genera resultados entre 2 y 5 y dos opciones', () {
      final generador = GeneradorDeSumas(random: Random(10));

      for (var i = 0; i < 100; i++) {
        final suma = generador.generar(1);
        final opciones = generador.opciones(suma, 1);

        expect(suma.resultado, inInclusiveRange(2, 5));
        expect(opciones, hasLength(2));
        expect(opciones, contains(suma.resultado));
        expect(opciones.toSet(), hasLength(2));
      }
    });

    test('el nivel 2 genera resultados hasta 7 y tres opciones', () {
      final generador = GeneradorDeSumas(random: Random(20));

      for (var i = 0; i < 100; i++) {
        final suma = generador.generar(2);
        final opciones = generador.opciones(suma, 2);

        expect(suma.resultado, inInclusiveRange(2, 7));
        expect(opciones, hasLength(3));
        expect(opciones, contains(suma.resultado));
        expect(opciones.toSet(), hasLength(3));
      }
    });

    test('el nivel 3 genera resultados hasta 10 y tres opciones', () {
      final generador = GeneradorDeSumas(random: Random(30));

      for (var i = 0; i < 100; i++) {
        final suma = generador.generar(3);
        final opciones = generador.opciones(suma, 3);

        expect(suma.resultado, inInclusiveRange(2, 10));
        expect(opciones, hasLength(3));
        expect(opciones, contains(suma.resultado));
        expect(opciones.toSet(), hasLength(3));
      }
    });

    test('rechaza niveles que no existen', () {
      final generador = GeneradorDeSumas(random: Random(1));
      expect(() => generador.generar(0), throwsArgumentError);
      expect(() => generador.generar(4), throwsArgumentError);
    });
  });
}
