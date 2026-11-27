import 'package:flutter/material.dart';

import '../logic/partida.dart';
import '../services/audio_service.dart';
import '../services/progress_service.dart';
import '../theme.dart';

/// Resultado visual para que el niño reconozca sus logros.
class PremioScreen extends StatefulWidget {
  const PremioScreen({
    super.key,
    required this.estrellas,
    required this.stickerNuevo,
    this.nuevoNivelDesbloqueado = false,
  });

  final int estrellas;
  final int? stickerNuevo;
  final bool nuevoNivelDesbloqueado;

  @override
  State<PremioScreen> createState() => _PremioScreenState();
}

class _PremioScreenState extends State<PremioScreen> {
  @override
  void initState() {
    super.initState();
    AudioService.instance.reproducirMusicaFondo();
  }

  void _volverAlMenu() {
    Navigator.popUntil(context, (route) => route.isFirst);
    AudioService.instance.reproducirMusicaFondo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Spacer(),
              Image.asset(
                'assets/images/personajes/manzana_magica.png',
                height: 150,
                fit: BoxFit.contain,
              ),
              const Icon(Icons.celebration_rounded, size: 68, color: AppColors.naranja),
              Text(
                '¡Muy bien!',
                style: Theme.of(context).textTheme.headlineLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 14),
              Semantics(
                label: '${widget.estrellas} de ${Partida.rondasPorNivel} estrellas',
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    Partida.rondasPorNivel,
                    (index) => Icon(
                      index < widget.estrellas ? Icons.star_rounded : Icons.star_border_rounded,
                      size: 48,
                      color: AppColors.amarillo,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (widget.nuevoNivelDesbloqueado) ...[
                const Icon(Icons.lock_open_rounded, size: 44, color: AppColors.verde),
                const Text(
                  '¡Nueva aventura!',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: AppColors.verde),
                ),
                const SizedBox(height: 12),
              ],
              if (widget.stickerNuevo != null) ...[
                const Text('🎁', style: TextStyle(fontSize: 34)),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.amarillo, width: 4),
                  ),
                  child: Text(
                    ProgressService.stickers[widget.stickerNuevo!],
                    style: const TextStyle(fontSize: 64),
                  ),
                ),
              ] else if (widget.estrellas < ProgressService.estrellasParaSticker) ...[
                const Icon(Icons.favorite_rounded, size: 54, color: AppColors.rojo),
              ],
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _AccionPremio(
                    icono: Icons.replay_rounded,
                    color: AppColors.azul,
                    etiqueta: 'Elegir otra aventura',
                    onPressed: () {
                                        Navigator.pop(context);
                    },
                  ),
                  _AccionPremio(
                    icono: Icons.home_rounded,
                    color: AppColors.verde,
                    etiqueta: 'Ir al inicio',
                    onPressed: _volverAlMenu,
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccionPremio extends StatelessWidget {
  const _AccionPremio({
    required this.icono,
    required this.color,
    required this.etiqueta,
    required this.onPressed,
  });

  final IconData icono;
  final Color color;
  final String etiqueta;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: etiqueta,
      child: SizedBox(
        width: 84,
        height: 84,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            shape: const CircleBorder(),
            padding: EdgeInsets.zero,
            elevation: 4,
          ),
          child: Icon(icono, size: 48),
        ),
      ),
    );
  }
}
