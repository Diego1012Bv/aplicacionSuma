import 'package:flutter/material.dart';

/// Muestra los personajes ilustrados de la aplicación con un movimiento suave.
class Personaje extends StatefulWidget {
  const Personaje({
    super.key,
    required this.emoji,
    this.tamano = 96,
    this.celebrando = false,
  });

  final String emoji;
  final double tamano;
  final bool celebrando;

  @override
  State<Personaje> createState() => _PersonajeState();
}

class _PersonajeState extends State<Personaje>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controlador;

  String get _asset => widget.emoji == '🍌'
      ? 'assets/images/personajes/platano_sabio.png'
      : 'assets/images/personajes/manzana_magica.png';

  @override
  void initState() {
    super.initState();
    _controlador = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final escalaFinal = widget.celebrando ? 1.10 : 1.04;
    return AnimatedBuilder(
      animation: _controlador,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, -4 * _controlador.value),
        child: Transform.scale(
          scale: 1 + (escalaFinal - 1) * _controlador.value,
          child: child,
        ),
      ),
      child: Image.asset(
        _asset,
        width: widget.tamano,
        height: widget.tamano,
        fit: BoxFit.contain,
        semanticLabel: widget.emoji == '🍌' ? 'Plátano Sabio' : 'Manzana Mágica',
      ),
    );
  }
}
