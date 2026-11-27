import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Cuatro movimientos diferentes para reutilizar al Plátano Sabio en la app.
class MascotaAnimada extends StatefulWidget {
  const MascotaAnimada({
    super.key,
    required this.asset,
    this.variante = 0,
    this.size = 164,
  });

  final String asset;
  final int variante;
  final double size;

  @override
  State<MascotaAnimada> createState() => _MascotaAnimadaState();
}

class _MascotaAnimadaState extends State<MascotaAnimada>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 720 + (widget.variante % 4) * 130),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: Image.asset(
        widget.asset,
        width: widget.size,
        height: widget.size,
        fit: BoxFit.contain,
        semanticLabel: 'Plátano Sabio te anima',
      ),
      builder: (context, child) {
        final wave = math.sin(_controller.value * math.pi * 2);
        switch (widget.variante % 4) {
          case 0:
            // Brinco de ánimo.
            return Transform.translate(
              offset: Offset(0, -10 * (1 - math.cos(_controller.value * math.pi * 2)) / 2),
              child: child,
            );
          case 1:
            // Se balancea con confianza.
            return Transform.rotate(angle: wave * 0.075, child: child);
          case 2:
            // Pulso alegre.
            return Transform.scale(scale: 0.96 + _controller.value * 0.09, child: child);
          default:
            // Pequeño baile lateral.
            return Transform.translate(
              offset: Offset(wave * 7, -4 * (1 - math.cos(_controller.value * math.pi * 2))),
              child: Transform.rotate(angle: wave * 0.045, child: child),
            );
        }
      },
    );
  }
}
