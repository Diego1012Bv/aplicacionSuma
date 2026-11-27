import 'package:flutter/material.dart';

import '../theme.dart';

class BienvenidaNivel extends StatefulWidget {
  const BienvenidaNivel({super.key, required this.nivel, required this.onComenzar});

  final int nivel;
  final VoidCallback onComenzar;

  @override
  State<BienvenidaNivel> createState() => _BienvenidaNivelState();
}

class _BienvenidaNivelState extends State<BienvenidaNivel>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Material(
        color: const Color(0xEAF1FFF0),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 420),
                padding: const EdgeInsets.fromLTRB(24, 26, 24, 28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(36),
                  border: Border.all(color: AppColors.amarillo, width: 5),
                  boxShadow: const [
                    BoxShadow(color: Color(0x332E7D32), blurRadius: 22, offset: Offset(0, 10)),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '¡Hola, explorador!',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: AppColors.rojo,
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '¡Bienvenido a la aventura ${widget.nivel}!',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) => Transform.translate(
                        offset: Offset(0, -9 * _controller.value),
                        child: Transform.rotate(
                          angle: (_controller.value - 0.5) * 0.08,
                          child: child,
                        ),
                      ),
                      child: Image.asset(
                        'assets/images/personajes/manzana_magica.png',
                        height: 210,
                        fit: BoxFit.contain,
                        semanticLabel: 'Manzana Mágica te da la bienvenida',
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '¡Vamos a jugar y aprender juntos!',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: AppColors.texto),
                    ),
                    const SizedBox(height: 22),
                    Semantics(
                      button: true,
                      label: 'Comenzar nivel',
                      child: SizedBox(
                        width: 104,
                        height: 104,
                        child: ElevatedButton(
                          onPressed: widget.onComenzar,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.verde,
                            foregroundColor: Colors.white,
                            shape: const CircleBorder(),
                            side: const BorderSide(color: AppColors.amarillo, width: 6),
                            padding: EdgeInsets.zero,
                            elevation: 7,
                          ),
                          child: const Icon(Icons.play_arrow_rounded, size: 70),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text('Toca para comenzar', style: TextStyle(fontSize: 15, color: Colors.black54)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
