import 'package:flutter/material.dart';

/// Muestra una cantidad de frutas agrupadas en una tarjeta.
class GrupoFrutas extends StatelessWidget {
  const GrupoFrutas({super.key, required this.emoji, required this.cantidad});

  final String emoji;
  final int cantidad;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 4,
        runSpacing: 4,
        children: List.generate(
          cantidad,
          (_) => Text(emoji, style: const TextStyle(fontSize: 40)),
        ),
      ),
    );
  }
}
