import 'package:flutter/material.dart';

import '../data/niveles.dart';
import '../services/audio_service.dart';
import '../services/progress_service.dart';
import '../theme.dart';
import 'game_screen.dart';
import 'instrucciones_screen.dart';

/// Selección de nivel con botones visuales grandes y navegación por iconos.
class LevelSelectionScreen extends StatefulWidget {
  const LevelSelectionScreen({
    super.key,
    this.reanudarMusicaAlVolver = false,
  });

  final bool reanudarMusicaAlVolver;

  @override
  State<LevelSelectionScreen> createState() => _LevelSelectionScreenState();
}

class _LevelSelectionScreenState extends State<LevelSelectionScreen> {
  void _volverAlMenu() {
    Navigator.pop(context);
    if (widget.reanudarMusicaAlVolver) {
      AudioService.instance.reproducirMusicaMenu();
    }
  }

  Future<void> _seleccionarNivel(NivelInfo nivel, bool desbloqueado) async {
    if (!desbloqueado) {
      AudioService.instance.efecto(AudioService.sfxIntentar);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('¡Pronto descubrirás esta aventura!')),
      );
      return;
    }

    AudioService.instance.efecto(AudioService.sfxBoton);
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => GameScreen(nivel: nivel.numero)),
    );
    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final progreso = ProgressService.instance;

    return Scaffold(
      appBar: AppBar(
        title: const Text('🍎 🍌 🍓'),
        centerTitle: true,
        leading: IconButton.filledTonal(
          tooltip: 'Volver al menú',
          icon: const Icon(Icons.home_rounded, size: 30),
          onPressed: _volverAlMenu,
        ),
        actions: [
          IconButton.filledTonal(
            tooltip: 'Ver la historia',
            icon: const Icon(Icons.auto_stories_rounded, size: 28),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const InstruccionesScreen()),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
          children: [
            Text(
              '¡Elige una fruta!',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 6),
            const Text(
              'Toca una aventura para comenzar',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 17, color: AppColors.texto),
            ),
            const SizedBox(height: 20),
            for (final nivel in nivelesFrutiSumas)
              _TarjetaNivel(
                nivel: nivel,
                desbloqueado: progreso.nivelDesbloqueado(nivel.numero),
                mejorPuntuacion: progreso.mejorPuntuacionDe(nivel.numero),
                onTap: () => _seleccionarNivel(
                  nivel,
                  progreso.nivelDesbloqueado(nivel.numero),
                ),
              ),
            const SizedBox(height: 8),
            Center(
              child: IconButton.filledTonal(
                tooltip: 'Volver al menú principal',
                onPressed: _volverAlMenu,
                icon: const Icon(Icons.home_rounded, size: 34),
                style: IconButton.styleFrom(
                  minimumSize: const Size(72, 72),
                  backgroundColor: AppColors.azul.withValues(alpha: 0.18),
                  foregroundColor: AppColors.azul,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TarjetaNivel extends StatelessWidget {
  const _TarjetaNivel({
    required this.nivel,
    required this.desbloqueado,
    required this.mejorPuntuacion,
    required this.onTap,
  });

  final NivelInfo nivel;
  final bool desbloqueado;
  final int mejorPuntuacion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.botonesRespuesta[(nivel.numero - 1) % AppColors.botonesRespuesta.length];
    final nombreEstado = desbloqueado ? 'abierto' : 'cerrado';
    final etiqueta = 'Aventura ${nivel.numero}, ${nivel.nombre}, $nombreEstado. '
        'Mejor puntuación: $mejorPuntuacion de 5 estrellas.';

    return Semantics(
      button: true,
      label: etiqueta,
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        elevation: desbloqueado ? 4 : 1,
        color: desbloqueado ? Colors.white : const Color(0xFFE6E6E6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: BorderSide(color: desbloqueado ? color : Colors.black26, width: 3),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Row(
              children: [
                Container(
                  width: 82,
                  height: 82,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: desbloqueado ? color.withValues(alpha: 0.15) : Colors.black12,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    desbloqueado ? nivel.personaje : '🔒',
                    style: const TextStyle(fontSize: 49),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${nivel.numero}',
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                          color: desbloqueado ? color : Colors.black38,
                        ),
                      ),
                      Row(
                        children: List.generate(
                          5,
                          (i) => Icon(
                            i < mejorPuntuacion ? Icons.star_rounded : Icons.star_border_rounded,
                            size: 23,
                            color: AppColors.amarillo,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: desbloqueado ? color : Colors.black26,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    desbloqueado ? Icons.play_arrow_rounded : Icons.lock_rounded,
                    color: Colors.white,
                    size: 42,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
