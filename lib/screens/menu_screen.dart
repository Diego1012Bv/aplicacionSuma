import 'dart:async';

import 'package:flutter/material.dart';

import '../services/audio_service.dart';
import '../services/progress_service.dart';
import '../theme.dart';
import 'collection_screen.dart';
import 'instrucciones_screen.dart';
import 'level_selection_screen.dart';
import 'settings_screen.dart';

/// Menú principal con navegación visual: el botón de jugar no depende de leer.
class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  void initState() {
    super.initState();
    AudioService.instance.reproducirMusicaFondo();
  }

  Future<void> _abrir(Widget pantalla) async {
    // En navegadores la reproducción automática puede estar bloqueada hasta
    // el primer gesto del usuario. Reintentamos iniciar la música en este toque.
    unawaited(AudioService.instance.reproducirMusicaFondo());
    unawaited(AudioService.instance.efecto(AudioService.sfxBoton));
    // La música de fondo continúa entre las pantallas de la aplicación.
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => pantalla),
    );
    if (!mounted) return;
    if (ModalRoute.of(context)?.isCurrent != true) return;
    setState(() {});
    AudioService.instance.reproducirMusicaFondo();
  }

  @override
  Widget build(BuildContext context) {
    final progreso = ProgressService.instance;
    final alto = MediaQuery.sizeOf(context).height;
    final tamanoMascotas = alto < 720 ? 170.0 : 215.0;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight - 28),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Spacer(),
                      IconButton.filledTonal(
                        tooltip: 'Ajustes para adultos',
                        onPressed: () => _abrir(const SettingsScreen()),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.texto,
                          minimumSize: const Size(54, 54),
                        ),
                        icon: const Icon(Icons.settings_rounded, size: 30),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Fruti Sumas',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          fontSize: 40,
                          color: AppColors.rojo,
                          shadows: const [
                            Shadow(color: Color(0x55F9A825), offset: Offset(2, 3), blurRadius: 1),
                          ],
                        ),
                  ),
                  const SizedBox(height: 2),
                  SizedBox(
                    height: tamanoMascotas,
                    child: Image.asset(
                      'assets/images/personajes/mascotas_principales.png',
                      fit: BoxFit.contain,
                      semanticLabel: 'Manzana Mágica y Plátano Sabio',
                    ),
                  ),
                  const SizedBox(height: 8),
                  _BotonJugar(
                    onPressed: () => _abrir(const LevelSelectionScreen()),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '¡Toca el botón de jugar!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.texto,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _AccionVisual(
                        icono: Icons.auto_stories_rounded,
                        etiqueta: 'Historia',
                        color: AppColors.azul,
                        onPressed: () => _abrir(const InstruccionesScreen()),
                      ),
                      const SizedBox(width: 24),
                      _AccionVisual(
                        icono: Icons.emoji_events_rounded,
                        etiqueta: 'Premios',
                        color: AppColors.morado,
                        onPressed: () => _abrir(const CollectionScreen()),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _ProgresoVisual(
                    estrellas: progreso.estrellasTotales,
                    nivelActual: progreso.nivelActual,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BotonJugar extends StatefulWidget {
  const _BotonJugar({required this.onPressed});

  final VoidCallback onPressed;

  @override
  State<_BotonJugar> createState() => _BotonJugarState();
}

class _BotonJugarState extends State<_BotonJugar> {
  bool _presionado = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Comenzar a jugar',
      hint: 'Abre la selección de aventuras',
      child: GestureDetector(
        onTapDown: (_) => setState(() => _presionado = true),
        onTapCancel: () => setState(() => _presionado = false),
        onTapUp: (_) => setState(() => _presionado = false),
        onTap: widget.onPressed,
        child: AnimatedScale(
          scale: _presionado ? 0.94 : 1,
          duration: const Duration(milliseconds: 120),
          child: Container(
            width: 174,
            height: 174,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.amarillo,
              border: Border.all(color: Colors.white, width: 7),
              boxShadow: const [
                BoxShadow(color: Color(0x553E2723), blurRadius: 8, offset: Offset(0, 7)),
              ],
            ),
            padding: const EdgeInsets.all(10),
            child: DecoratedBox(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF55D66B), Color(0xFF159447)],
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.play_arrow_rounded,
                  size: 108,
                  color: Colors.white,
                  shadows: [Shadow(color: Color(0x552B6D36), offset: Offset(0, 4), blurRadius: 2)],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AccionVisual extends StatelessWidget {
  const _AccionVisual({
    required this.icono,
    required this.etiqueta,
    required this.color,
    required this.onPressed,
  });

  final IconData icono;
  final String etiqueta;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: etiqueta,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(24),
        child: SizedBox(
          width: 118,
          child: Column(
            children: [
              Container(
                width: 82,
                height: 82,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(26),
                  boxShadow: const [
                    BoxShadow(color: Color(0x223E2723), blurRadius: 5, offset: Offset(0, 4)),
                  ],
                ),
                child: Icon(icono, color: Colors.white, size: 48),
              ),
              const SizedBox(height: 6),
              Text(
                etiqueta,
                style: const TextStyle(
                  fontSize: 15,
                  color: AppColors.texto,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProgresoVisual extends StatelessWidget {
  const _ProgresoVisual({required this.estrellas, required this.nivelActual});

  final int estrellas;
  final int nivelActual;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_rounded, color: AppColors.amarillo, size: 28),
          const SizedBox(width: 4),
          Text(
            '$estrellas',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 16),
          for (var i = 1; i <= 3; i++) ...[
            Icon(
              i <= nivelActual ? Icons.local_florist_rounded : Icons.lock_rounded,
              color: i <= nivelActual ? AppColors.verde : Colors.black26,
              size: 22,
            ),
            if (i < 3) const SizedBox(width: 5),
          ],
        ],
      ),
    );
  }
}
