import 'package:flutter/material.dart';

import '../services/audio_service.dart';
import '../services/progress_service.dart';
import '../theme.dart';

/// Preferencias de audio y acceso protegido al reinicio del progreso.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Future<void> _cambiarVolumenMusica(double valor) async {
    await ProgressService.instance.actualizarVolumenMusica(valor);
    await AudioService.instance.aplicarVolumenes();
    if (mounted) setState(() {});
  }

  Future<void> _cambiarVolumenEfectos(double valor) async {
    await ProgressService.instance.actualizarVolumenEfectos(valor);
    await AudioService.instance.aplicarVolumenes();
    if (mounted) setState(() {});
  }

  Future<void> _reiniciarProgreso() async {
    final respuesta = await showDialog<String>(
      context: context,
      builder: (_) => const _DialogoZonaAdultos(),
    );

    if (!mounted || respuesta == null) return;

    if (respuesta != '20') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Respuesta incorrecta. El progreso sigue protegido.'),
        ),
      );
      return;
    }

    final confirmar = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('¿Borrar el progreso?'),
        content: const Text(
          'Se reiniciarán los niveles desbloqueados, las estrellas y los stickers. '
          'Los ajustes de volumen se conservarán.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Borrar progreso'),
          ),
        ],
      ),
    );

    if (!mounted || confirmar != true) return;

    await ProgressService.instance.reiniciar();
    if (!mounted) return;

    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('El progreso se reinició.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final progreso = ProgressService.instance;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajustes'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text('🔊', textAlign: TextAlign.center, style: TextStyle(fontSize: 68)),
            Text(
              'Sonido del juego',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            _ControlVolumen(
              titulo: 'Música',
              icono: Icons.music_note_rounded,
              valor: progreso.volumenMusica,
              onChanged: _cambiarVolumenMusica,
            ),
            const SizedBox(height: 18),
            _ControlVolumen(
              titulo: 'Efectos',
              icono: Icons.auto_awesome_rounded,
              valor: progreso.volumenEfectos,
              onChanged: _cambiarVolumenEfectos,
            ),
            const SizedBox(height: 24),
            Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Progreso guardado',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text('Nivel desbloqueado: ${progreso.nivelActual}'),
                    Text('Estrellas acumuladas: ${progreso.estrellasTotales}'),
                    Text('Stickers: ${progreso.stickersDesbloqueados.length}/${ProgressService.stickers.length}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),
            OutlinedButton.icon(
              onPressed: _reiniciarProgreso,
              icon: const Icon(Icons.restart_alt_rounded),
              label: const Text('Reiniciar progreso (adultos)'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(60),
                foregroundColor: AppColors.rojo,
                textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Las preferencias se guardan únicamente en este dispositivo. '
              'La aplicación no utiliza voz ni narración automática. La música y los efectos se pueden activar o desactivar por separado.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}


/// El diálogo administra su propio controlador para no destruir el TextField
/// mientras Flutter todavía está retirando sus dependencias del árbol.
class _DialogoZonaAdultos extends StatefulWidget {
  const _DialogoZonaAdultos();

  @override
  State<_DialogoZonaAdultos> createState() => _DialogoZonaAdultosState();
}

class _DialogoZonaAdultosState extends State<_DialogoZonaAdultos> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _enviarRespuesta() {
    Navigator.of(context).pop(_controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Zona para adultos'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Para continuar, resuelve esta operación: 12 + 8'),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            autofocus: true,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _enviarRespuesta(),
            decoration: const InputDecoration(
              labelText: 'Respuesta',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _enviarRespuesta,
          child: const Text('Continuar'),
        ),
      ],
    );
  }
}

class _ControlVolumen extends StatelessWidget {
  const _ControlVolumen({
    required this.titulo,
    required this.icono,
    required this.valor,
    required this.onChanged,
  });

  final String titulo;
  final IconData icono;
  final double valor;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Icon(icono, size: 30, color: AppColors.azul),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    titulo,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                Text('${(valor * 100).round()}%'),
              ],
            ),
            Slider(
              value: valor,
              min: 0,
              max: 1,
              divisions: 10,
              label: '${(valor * 100).round()}%',
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}
