import 'package:flutter/material.dart';

import '../data/mensajes_animo.dart';
import '../theme.dart';
import 'mascota_animada.dart';

class AnimoPlatano extends StatelessWidget {
  const AnimoPlatano({super.key, required this.variante});

  final int variante;

  static const _iconos = <IconData>[
    Icons.star_rounded,
    Icons.favorite_rounded,
    Icons.lightbulb_rounded,
    Icons.celebration_rounded,
  ];

  static const _colores = <Color>[
    Color(0xFFFFB300),
    Color(0xFFE85D9E),
    Color(0xFFFF8F00),
    Color(0xFF7E57C2),
  ];

  @override
  Widget build(BuildContext context) {
    final indice = variante % mensajesAnimo.length;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE9F5FF), Color(0xFFF5ECFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.azul, width: 3),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 116,
            height: 116,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: MascotaAnimada(
                    key: ValueKey('platano-$variante'),
                    asset: 'assets/images/personajes/platano_sabio.png',
                    variante: variante,
                    size: 116,
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: DecoratedBox(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Icon(
                        _iconos[indice],
                        color: _colores[indice],
                        size: 27,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Text(
                mensajesAnimo[indice],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.texto,
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
