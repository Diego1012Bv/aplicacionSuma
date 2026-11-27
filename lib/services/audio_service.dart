import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

import 'progress_service.dart';

/// Reproduce música instrumental de fondo y efectos breves.
/// No utiliza narración, voz sintética ni TTS.
class AudioService {
  AudioService._();

  static final AudioService instance = AudioService._();

  static const sfxBoton = 'sfx_boton.mp3';
  static const sfxAcierto = 'sfx_acierto.mp3';
  static const sfxIntentar = 'sfx_intentar.mp3';
  static const musicaFondo = 'musica_fondo.mp3';

  final AudioPlayer _musica = AudioPlayer();
  final AudioPlayer _efectos = AudioPlayer();
  bool _musicaConfigurada = false;

  /// Inicia una sola instancia de música ambiental en bucle.
  /// El volumen inicial se configura bajo desde ProgressService (20%).
  Future<void> reproducirMusicaFondo() async {
    final volumen = ProgressService.instance.volumenMusica.clamp(0.0, 1.0).toDouble();
    if (volumen <= 0) {
      await detenerMusica();
      return;
    }

    try {
      if (!_musicaConfigurada) {
        await _musica.setReleaseMode(ReleaseMode.loop);
        _musicaConfigurada = true;
      }
      await _musica.setVolume(volumen);
      if (_musica.state != PlayerState.playing) {
        await _musica.play(AssetSource('audio/$musicaFondo'));
      }
    } catch (error) {
      debugPrint('Audio: no se pudo reproducir la música de fondo ($error)');
    }
  }

  /// Alias conservado para las pantallas que utilizaban el nombre anterior.
  Future<void> reproducirMusicaMenu() => reproducirMusicaFondo();

  Future<void> detenerMusica() async {
    try {
      if (_musica.state == PlayerState.playing) {
        await _musica.stop();
      }
    } catch (error) {
      debugPrint('Audio: no se pudo detener la música ($error)');
    }
  }

  Future<void> efecto(String archivo) async {
    if (ProgressService.instance.volumenEfectos <= 0) return;
    try {
      await _efectos.stop();
      await _efectos.setVolume(ProgressService.instance.volumenEfectos);
      await _efectos.play(AssetSource('audio/$archivo'));
    } catch (error) {
      debugPrint('Audio: no se pudo reproducir $archivo ($error)');
    }
  }

  /// Aplica los cambios del panel de ajustes sin reiniciar la aplicación.
  Future<void> aplicarVolumenes() async {
    try {
      await _efectos.setVolume(ProgressService.instance.volumenEfectos);
      if (ProgressService.instance.volumenMusica <= 0) {
        await detenerMusica();
      } else {
        await reproducirMusicaFondo();
      }
    } catch (error) {
      debugPrint('Audio: no se pudieron aplicar los volúmenes ($error)');
    }
  }
}
