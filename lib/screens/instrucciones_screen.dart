import 'package:flutter/material.dart';

import '../data/fruti_novela.dart';
import '../theme.dart';
import '../widgets/personaje.dart';
import 'level_selection_screen.dart';

/// Fruti novela visual: el niño sigue imágenes, personajes y flechas grandes.
class InstruccionesScreen extends StatefulWidget {
  const InstruccionesScreen({super.key});

  @override
  State<InstruccionesScreen> createState() => _InstruccionesScreenState();
}

class _InstruccionesScreenState extends State<InstruccionesScreen> {
  final PageController _controlador = PageController();
  int _pagina = 0;

  bool get _esUltima => _pagina == escenasFrutiNovela.length - 1;

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  void _irA(int pagina) {
    _controlador.animateToPage(
      pagina,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void _jugar() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const LevelSelectionScreen(reanudarMusicaAlVolver: true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton.filledTonal(
                    tooltip: 'Saltar historia',
                    onPressed: _jugar,
                    icon: const Icon(Icons.fast_forward_rounded, size: 30),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controlador,
                itemCount: escenasFrutiNovela.length,
                onPageChanged: (i) => setState(() => _pagina = i),
                itemBuilder: (context, i) => _Escena(escena: escenasFrutiNovela[i]),
              ),
            ),
            _Indicador(total: escenasFrutiNovela.length, actual: _pagina),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _FlechaAccion(
                    etiqueta: 'Escena anterior',
                    icono: Icons.arrow_back_rounded,
                    color: AppColors.azul,
                    habilitado: _pagina > 0,
                    onPressed: () => _irA(_pagina - 1),
                  ),
                  _FlechaAccion(
                    etiqueta: _esUltima ? 'Comenzar a jugar' : 'Escena siguiente',
                    icono: _esUltima ? Icons.play_arrow_rounded : Icons.arrow_forward_rounded,
                    color: AppColors.verde,
                    onPressed: _esUltima ? _jugar : () => _irA(_pagina + 1),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Escena extends StatelessWidget {
  const _Escena({required this.escena});

  final EscenaFrutiNovela escena;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              escena.titulo,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 14),
            Personaje(emoji: escena.personaje, tamano: 150),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: AppColors.amarillo, width: 3),
              ),
              child: Text(
                escena.ilustracion,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 42),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              escena.texto,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 19, height: 1.35, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            const Text(
              'Mira las imágenes y sigue las flechas',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: AppColors.texto),
            ),
          ],
        ),
      ),
    );
  }
}

class _FlechaAccion extends StatelessWidget {
  const _FlechaAccion({
    required this.etiqueta,
    required this.icono,
    required this.color,
    required this.onPressed,
    this.habilitado = true,
  });

  final String etiqueta;
  final IconData icono;
  final Color color;
  final VoidCallback onPressed;
  final bool habilitado;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: etiqueta,
      child: SizedBox(
        width: 76,
        height: 76,
        child: ElevatedButton(
          onPressed: habilitado ? onPressed : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            disabledBackgroundColor: Colors.black12,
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

class _Indicador extends StatelessWidget {
  const _Indicador({required this.total, required this.actual});

  final int total;
  final int actual;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Escena ${actual + 1} de $total',
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          total,
          (i) => AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            margin: const EdgeInsets.symmetric(horizontal: 6),
            width: i == actual ? 26 : 14,
            height: 14,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: i == actual ? AppColors.naranja : Colors.black12,
            ),
          ),
        ),
      ),
    );
  }
}
