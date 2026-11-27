import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../logic/generador_de_sumas.dart';

/// Guarda el progreso de forma local en el dispositivo.
/// No recopila nombres, ubicación ni datos personales de los niños.
class ProgressService {
  ProgressService._();

  static final ProgressService instance = ProgressService._();

  static const stickers = ['🍎', '🍌', '🍓', '🍇', '🍊'];
  static const estrellasParaDesbloquearNivel = 4;
  static const estrellasParaSticker = 3;

  late SharedPreferences _prefs;

  /// Nivel más alto disponible. Se conserva el nombre para compatibilidad
  /// con el código de la primera versión.
  int nivelActual = 1;
  int estrellasTotales = 0;
  Set<int> stickersDesbloqueados = <int>{};
  Map<int, int> mejoresPuntuaciones = <int, int>{};
  double volumenMusica = 0.20;
  double volumenEfectos = 1.0;

  Future<void> cargar() async {
    _prefs = await SharedPreferences.getInstance();

    nivelActual = (_prefs.getInt('nivelActual') ?? 1)
        .clamp(1, GeneradorDeSumas.nivelMaximo)
        .toInt();
    estrellasTotales = (_prefs.getInt('estrellasTotales') ?? 0).clamp(0, 1 << 30)
        .toInt();

    stickersDesbloqueados = (_prefs.getStringList('stickers') ?? <String>[])
        .map(int.tryParse)
        .whereType<int>()
        .where((id) => id >= 0 && id < stickers.length)
        .toSet();

    final volumenMusicaGuardado = _prefs.getDouble('volumenMusica');
    final musicaMigrada = _prefs.getBool('musicaFondoVolumenBajoMigrado') ?? false;
    // En versiones anteriores, 0.5 era el valor predeterminado. Como ahora
    // la música es ambiental, se baja una sola vez a 0.20 si se conservó ese
    // valor por defecto. Las preferencias personalizadas distintas de 0.5
    // se respetan.
    if (!musicaMigrada) {
      if (volumenMusicaGuardado == null || volumenMusicaGuardado == 0.5) {
        await _prefs.setDouble('volumenMusica', 0.20);
      }
      await _prefs.setBool('musicaFondoVolumenBajoMigrado', true);
    }
    volumenMusica = (_prefs.getDouble('volumenMusica') ?? 0.20)
        .clamp(0.0, 1.0)
        .toDouble();
    volumenEfectos = (_prefs.getDouble('volumenEfectos') ??
            _prefs.getDouble('volumenVoz') ?? 1.0)
        .clamp(0.0, 1.0)
        .toDouble();

    mejoresPuntuaciones = <int, int>{};
    final datosGuardados = _prefs.getString('mejoresPuntuaciones');
    if (datosGuardados != null) {
      try {
        final decoded = jsonDecode(datosGuardados) as Map<String, dynamic>;
        for (final entry in decoded.entries) {
          final nivel = int.tryParse(entry.key);
          final estrellas = entry.value is num ? (entry.value as num).toInt() : null;
          if (nivel != null &&
              nivel >= 1 &&
              nivel <= GeneradorDeSumas.nivelMaximo &&
              estrellas != null &&
              estrellas >= 0 &&
              estrellas <= 5) {
            mejoresPuntuaciones[nivel] = estrellas;
          }
        }
      } catch (_) {
        // Si el dato local se dañó, se inicia el historial de mejores
        // puntuaciones sin impedir que el niño pueda jugar.
        mejoresPuntuaciones = <int, int>{};
      }
    }
  }

  Future<void> _guardar() async {
    await _prefs.setInt('nivelActual', nivelActual);
    await _prefs.setInt('estrellasTotales', estrellasTotales);
    await _prefs.setStringList(
      'stickers',
      stickersDesbloqueados.map((id) => id.toString()).toList(),
    );
    await _prefs.setDouble('volumenMusica', volumenMusica);
    await _prefs.setDouble('volumenEfectos', volumenEfectos);
    await _prefs.remove('volumenVoz');
    await _prefs.setString(
      'mejoresPuntuaciones',
      jsonEncode({
        for (final entry in mejoresPuntuaciones.entries)
          entry.key.toString(): entry.value,
      }),
    );
  }

  int mejorPuntuacionDe(int nivel) => mejoresPuntuaciones[nivel] ?? 0;

  bool nivelDesbloqueado(int nivel) => nivel >= 1 && nivel <= nivelActual;

  /// Registra una partida. Un resultado de 4/5 desbloquea el siguiente nivel;
  /// un resultado de 3/5 o más puede desbloquear un sticker nuevo.
  /// Repetir un nivel no bloqueado está permitido.
  Future<int?> registrarPartida({
    required int nivel,
    required int estrellas,
  }) async {
    if (nivel < 1 || nivel > GeneradorDeSumas.nivelMaximo) {
      throw ArgumentError.value(nivel, 'nivel', 'Nivel fuera de rango.');
    }
    if (estrellas < 0 || estrellas > 5) {
      throw ArgumentError.value(estrellas, 'estrellas', 'Debe estar entre 0 y 5.');
    }

    estrellasTotales += estrellas;
    final mejorAnterior = mejoresPuntuaciones[nivel] ?? 0;
    if (estrellas > mejorAnterior) {
      mejoresPuntuaciones[nivel] = estrellas;
    }

    if (estrellas >= estrellasParaDesbloquearNivel &&
        nivel == nivelActual &&
        nivelActual < GeneradorDeSumas.nivelMaximo) {
      nivelActual++;
    }

    int? nuevoSticker;
    if (estrellas >= estrellasParaSticker) {
      for (var id = 0; id < stickers.length; id++) {
        if (!stickersDesbloqueados.contains(id)) {
          stickersDesbloqueados.add(id);
          nuevoSticker = id;
          break;
        }
      }
    }

    await _guardar();
    return nuevoSticker;
  }

  Future<void> actualizarVolumenMusica(double valor) async {
    volumenMusica = valor.clamp(0.0, 1.0)
        .toDouble();
    await _prefs.setDouble('volumenMusica', volumenMusica);
  }

  Future<void> actualizarVolumenEfectos(double valor) async {
    volumenEfectos = valor.clamp(0.0, 1.0).toDouble();
    await _prefs.setDouble('volumenEfectos', volumenEfectos);
    await _prefs.remove('volumenVoz');
  }

  /// Reinicia el progreso del juego, pero conserva las preferencias de audio.
  Future<void> reiniciar() async {
    nivelActual = 1;
    estrellasTotales = 0;
    stickersDesbloqueados = <int>{};
    mejoresPuntuaciones = <int, int>{};
    await _guardar();
  }
}
