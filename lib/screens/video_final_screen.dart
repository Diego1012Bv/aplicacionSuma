import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

import '../services/audio_service.dart';
import '../theme.dart';
import 'premio_screen.dart';

/// Reproduce el video de celebración al terminar un nivel.
/// El resultado ya está guardado antes de llegar a esta pantalla.
class VideoFinalScreen extends StatefulWidget {
  const VideoFinalScreen({
    super.key,
    required this.estrellas,
    required this.stickerNuevo,
    required this.nuevoNivelDesbloqueado,
  });

  final int estrellas;
  final int? stickerNuevo;
  final bool nuevoNivelDesbloqueado;

  @override
  State<VideoFinalScreen> createState() => _VideoFinalScreenState();
}

class _VideoFinalScreenState extends State<VideoFinalScreen> {
  VideoPlayerController? _controller;
  bool _listo = false;
  bool _error = false;
  bool _finalizando = false;
  bool _orientacionRestaurada = false;

  @override
  void initState() {
    super.initState();
    unawaited(_iniciarVideo());
  }

  Future<void> _iniciarVideo() async {
    try {
      // El clip de celebración es silencioso; se pausa la música ambiental.
      await AudioService.instance.detenerMusica();
      // Android puede girar a horizontal para el clip 16:9. En Web dejamos
      // la orientación al navegador y el video se ajusta dentro de su viewport.
      if (!kIsWeb) {
        await SystemChrome.setPreferredOrientations(const [
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]);
        await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
      }
      if (!mounted) return;

      final controller = VideoPlayerController.asset(
        'assets/videos/cierre_nivel.mp4',
      );
      _controller = controller;
      controller.addListener(_verificarFin);

      await controller.initialize();
      await controller.setLooping(false);
      // El video se diseñó sin audio; se mantiene en silencio para respetar
      // los ajustes y evitar sonidos inesperados al terminar una partida.
      await controller.setVolume(0.0);
      if (!mounted) return;

      setState(() => _listo = true);
      await controller.play();
    } catch (error, stackTrace) {
      debugPrint('No se pudo iniciar el video de celebración: $error');
      debugPrintStack(stackTrace: stackTrace);
      await _restaurarPantalla();
      if (!mounted) return;
      setState(() => _error = true);
      // Si el video no está disponible, se conserva el ambiente musical.
      await AudioService.instance.reproducirMusicaFondo();
    }
  }

  void _verificarFin() {
    final controller = _controller;
    if (controller == null || _finalizando) return;

    final value = controller.value;
    final termino = value.isInitialized &&
        !value.isPlaying &&
        value.duration > Duration.zero &&
        value.position >= value.duration - const Duration(milliseconds: 350);

    if (termino) {
      unawaited(_continuarAPremios());
    }
  }

  Future<void> _restaurarPantalla() async {
    if (_orientacionRestaurada) return;
    _orientacionRestaurada = true;
    if (kIsWeb) return;
    try {
      await SystemChrome.setPreferredOrientations(const [
        DeviceOrientation.portraitUp,
      ]);
      await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    } catch (error) {
      debugPrint('No se pudo restaurar la orientación: $error');
    }
  }

  Future<void> _continuarAPremios() async {
    if (_finalizando) return;
    _finalizando = true;

    try {
      await _controller?.pause();
    } catch (_) {
      // Si el reproductor falló, se permite continuar a los premios.
    }

    await _restaurarPantalla();
    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => PremioScreen(
          estrellas: widget.estrellas,
          stickerNuevo: widget.stickerNuevo,
          nuevoNivelDesbloqueado: widget.nuevoNivelDesbloqueado,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller?.removeListener(_verificarFin);
    final controller = _controller;
    if (controller != null) {
      unawaited(controller.dispose());
    }
    if (!_orientacionRestaurada) {
      unawaited(_restaurarPantalla());
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;

    return Scaffold(
      backgroundColor: const Color(0xFF10251A),
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (_listo && controller != null && controller.value.isInitialized)
            Center(
              child: AspectRatio(
                aspectRatio: controller.value.aspectRatio,
                child: VideoPlayer(controller),
              ),
            )
          else
            _estadoCarga(),
          Positioned(
            top: 14,
            right: 18,
            child: SafeArea(
              child: Semantics(
                button: true,
                label: 'Saltar video y ver premios',
                child: Material(
                  color: AppColors.amarillo,
                  shape: const CircleBorder(),
                  elevation: 5,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: _continuarAPremios,
                    child: const SizedBox(
                      width: 58,
                      height: 58,
                      child: Icon(
                        Icons.skip_next_rounded,
                        size: 42,
                        color: AppColors.texto,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _estadoCarga() {
    if (_error) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/images/personajes/mascotas_principales.png',
                height: 170,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 12),
              const Text(
                '¡Nivel completado!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '¡Vamos a ver tus premios!',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: _continuarAPremios,
                icon: const Icon(Icons.arrow_forward_rounded),
                label: const Text('Continuar'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.verde,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.celebration_rounded, color: AppColors.amarillo, size: 76),
          SizedBox(height: 14),
          CircularProgressIndicator(color: AppColors.amarillo),
          SizedBox(height: 14),
          Text(
            '¡Preparando la celebración!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
