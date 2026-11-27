import 'package:flutter/material.dart';

import '../data/mensajes_animo.dart';
import '../logic/partida.dart';
import '../services/audio_service.dart';
import '../services/progress_service.dart';
import '../theme.dart';
import '../widgets/animo_platano.dart';
import '../widgets/bienvenida_nivel.dart';
import '../widgets/boton_grande.dart';
import '../widgets/grupo_frutas.dart';
import '../widgets/personaje.dart';
import 'video_final_screen.dart';

enum EstadoRonda { esperando, acierto, intento }

/// Pantalla de sumas. La bienvenida y el ánimo se comunican con personajes,
/// movimiento e ilustraciones; no requiere voz ni TTS.
class GameScreen extends StatefulWidget {
  const GameScreen({super.key, required this.nivel});

  final int nivel;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final Partida _partida;
  final SelectorAnimo _selectorAnimo = SelectorAnimo();
  EstadoRonda _estado = EstadoRonda.esperando;
  bool _procesandoRespuesta = false;
  bool _mostrarBienvenida = true;
  int _varianteAnimo = 0;
  int _idReaccion = 0;

  @override
  void initState() {
    super.initState();
    _partida = Partida(nivel: widget.nivel)..nuevaRonda();
  }

  void _comenzarNivel() {
    AudioService.instance.efecto(AudioService.sfxBoton);
    setState(() => _mostrarBienvenida = false);
  }

  Future<void> _responder(int valor) async {
    if (_procesandoRespuesta || _mostrarBienvenida || _estado == EstadoRonda.acierto) return;

    final correcta = _partida.responder(valor);

    if (correcta) {
      _procesandoRespuesta = true;
      AudioService.instance.efecto(AudioService.sfxAcierto);
      setState(() => _estado = EstadoRonda.acierto);
      await Future<void>.delayed(const Duration(milliseconds: 950));
      if (!mounted) return;

      if (_partida.avanzar()) {
        setState(() {
          _estado = EstadoRonda.esperando;
          _procesandoRespuesta = false;
        });
      } else {
        await _terminar();
      }
    } else {
      _procesandoRespuesta = true;
      AudioService.instance.efecto(AudioService.sfxIntentar);
      setState(() {
        _estado = EstadoRonda.intento;
        _varianteAnimo = _selectorAnimo.siguiente();
        _idReaccion++;
      });
      await Future<void>.delayed(const Duration(milliseconds: 1800));
      if (!mounted) return;
      setState(() {
        _estado = EstadoRonda.esperando;
        _procesandoRespuesta = false;
      });
    }
  }

  Future<void> _terminar() async {
    final progreso = ProgressService.instance;
    final nivelAntes = progreso.nivelActual;
    final stickerNuevo = await progreso.registrarPartida(
      nivel: _partida.nivel,
      estrellas: _partida.estrellas,
    );
    if (!mounted) return;

    // Primero se guarda el resultado; después se muestra la celebración.
    // El video puede omitirse y nunca afecta el progreso registrado.
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => VideoFinalScreen(
          estrellas: _partida.estrellas,
          stickerNuevo: stickerNuevo,
          nuevoNivelDesbloqueado: progreso.nivelActual > nivelAntes,
        ),
      ),
    );
  }

  Future<void> _confirmarSalida() async {
    final salir = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Pausamos la aventura?'),
        content: const Text('Tu partida actual no se guardará. Puedes empezar otra cuando regreses.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Seguir jugando'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Salir'),
          ),
        ],
      ),
    );
    if (salir == true && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final suma = _partida.sumaActual;
    final acierto = _estado == EstadoRonda.acierto;
    final intento = _estado == EstadoRonda.intento;
    final mostrarAyuda = _partida.mostrarPista && !acierto && !intento;

    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Column(
                children: [
                  _BarraSuperior(partida: _partida, onSalir: _confirmarSalida),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: LinearProgressIndicator(
                      minHeight: 10,
                      value: _partida.rondaActual / Partida.rondasPorNivel,
                      backgroundColor: Colors.black12,
                      color: AppColors.verde,
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(top: 12, bottom: 12),
                      child: Column(
                        children: [
                          if (intento) ...[
                            AnimoPlatano(
                              key: ValueKey('animo-$_idReaccion'),
                              variante: _varianteAnimo,
                            ),
                          ] else ...[
                            Personaje(emoji: '🍎', tamano: 98, celebrando: acierto),
                            const SizedBox(height: 4),
                            Text(
                              acierto ? '¡Lo lograste!' : '¡Vamos a contar frutas!',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ],
                          const SizedBox(height: 16),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(child: GrupoFrutas(emoji: _partida.fruta, cantidad: suma.a)),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Text('+', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppColors.texto)),
                              ),
                              Expanded(child: GrupoFrutas(emoji: _partida.fruta, cantidad: suma.b)),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Text(
                            '${suma.a} + ${suma.b} = ${acierto ? suma.resultado : '?'}',
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                          if (mostrarAyuda) ...[
                            const SizedBox(height: 16),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF1C7),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: AppColors.naranja, width: 2),
                              ),
                              child: Column(
                                children: [
                                  const Icon(Icons.lightbulb_rounded, size: 42, color: AppColors.naranja),
                                  const SizedBox(height: 4),
                                  const Text('¡Vamos a contar juntos!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Primero cuenta ${suma.a}. Después sigue con ${suma.b} más.',
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.bodyLarge,
                                  ),
                                ],
                              ),
                            ),
                          ],
                          if (acierto) ...[
                            const SizedBox(height: 12),
                            const Text('⭐ ¡Ganaste una estrella!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.verde)),
                          ],
                        ],
                      ),
                    ),
                  ),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 14,
                    runSpacing: 12,
                    children: [
                      for (var i = 0; i < _partida.opciones.length; i++)
                        BotonGrande(
                          texto: '${_partida.opciones[i]}',
                          ancho: 100,
                          color: AppColors.botonesRespuesta[i % AppColors.botonesRespuesta.length],
                          onPressed: acierto || _procesandoRespuesta || _mostrarBienvenida
                              ? null
                              : () => _responder(_partida.opciones[i]),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                ],
              ),
            ),
          ),
          if (_mostrarBienvenida)
            BienvenidaNivel(nivel: widget.nivel, onComenzar: _comenzarNivel),
        ],
      ),
    );
  }
}

class _BarraSuperior extends StatelessWidget {
  const _BarraSuperior({required this.partida, required this.onSalir});

  final Partida partida;
  final VoidCallback onSalir;

  @override
  Widget build(BuildContext context) {
    final estilo = Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: AppColors.texto,
        );
    return Row(
      children: [
        IconButton.filledTonal(
          tooltip: 'Salir de la partida',
          iconSize: 30,
          onPressed: onSalir,
          icon: const Icon(Icons.home_rounded),
        ),
        const Spacer(),
        Text('Ronda ${partida.rondaActual}/${Partida.rondasPorNivel}', style: estilo),
        const Spacer(),
        Text('⭐ ${partida.estrellas}', style: estilo),
        const SizedBox(width: 8),
      ],
    );
  }
}
