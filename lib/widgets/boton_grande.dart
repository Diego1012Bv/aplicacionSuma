import 'package:flutter/material.dart';

import '../services/audio_service.dart';
import '../theme.dart';

/// Botón grande (72 px de alto) con sonido al tocarlo.
class BotonGrande extends StatelessWidget {
  const BotonGrande({
    super.key,
    required this.texto,
    required this.onPressed,
    this.color = AppColors.naranja,
    this.ancho = 260,
  });

  final String texto;
  final VoidCallback? onPressed;
  final Color color;
  final double ancho;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ancho,
      height: 72,
      child: ElevatedButton(
        onPressed: onPressed == null
            ? null
            : () {
                AudioService.instance.efecto(AudioService.sfxBoton);
                onPressed!();
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          textStyle: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        child: FittedBox(fit: BoxFit.scaleDown, child: Text(texto)),
      ),
    );
  }
}
