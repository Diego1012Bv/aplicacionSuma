import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:fruti_sumas/logic/generador_de_sumas.dart';
import 'package:fruti_sumas/logic/partida.dart';

void main() {
  group('Partida', () {
    test('una respuesta correcta suma una estrella', () {
      final partida = Partida(
        nivel: 1,
        generador: GeneradorDeSumas(random: Random(5)),
      )..nuevaRonda();

      expect(partida.responder(partida.sumaActual.resultado), isTrue);
      expect(partida.estrellas, 1);
    });

    test('una respuesta incorrecta no resta estrellas y activa una pista', () {
      final partida = Partida(
        nivel: 1,
        generador: GeneradorDeSumas(random: Random(8)),
      )..nuevaRonda();

      final respuestaIncorrecta = partida.sumaActual.resultado == 2 ? 3 : 2;
      expect(partida.responder(respuestaIncorrecta), isFalse);
      expect(partida.estrellas, 0);
      expect(partida.intentos, 1);
      expect(partida.mostrarPista, isTrue);
    });

    test('una partida contiene cinco rondas', () {
      final partida = Partida(
        nivel: 2,
        generador: GeneradorDeSumas(random: Random(12)),
      )..nuevaRonda();

      expect(partida.rondaActual, 1);
      for (var ronda = 1; ronda < Partida.rondasPorNivel; ronda++) {
        expect(partida.avanzar(), isTrue);
      }
      expect(partida.rondaActual, Partida.rondasPorNivel);
      expect(partida.avanzar(), isFalse);
    });

    test('rechaza un nivel inválido', () {
      expect(() => Partida(nivel: 5), throwsArgumentError);
    });
  });
}
