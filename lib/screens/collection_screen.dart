import 'package:flutter/material.dart';

import '../services/progress_service.dart';
import '../theme.dart';

/// Álbum visual de stickers obtenidos al completar partidas.
class CollectionScreen extends StatefulWidget {
  const CollectionScreen({super.key});

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  @override
  Widget build(BuildContext context) {
    final progreso = ProgressService.instance;

    return Scaffold(
      appBar: AppBar(
        title: const Text('🎁'),
        centerTitle: true,
        leading: IconButton.filledTonal(
          tooltip: 'Volver',
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_rounded, size: 28),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Icon(Icons.emoji_events_rounded, size: 72, color: AppColors.amarillo),
              Text(
                '${progreso.stickersDesbloqueados.length}/${ProgressService.stickers.length}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: GridView.builder(
                  itemCount: ProgressService.stickers.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.15,
                  ),
                  itemBuilder: (context, index) {
                    final desbloqueado = progreso.stickersDesbloqueados.contains(index);
                    return Semantics(
                      label: desbloqueado ? 'Fruta conseguida' : 'Premio todavía cerrado',
                      child: Container(
                        decoration: BoxDecoration(
                          color: desbloqueado ? Colors.white : const Color(0xFFE8E8E8),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: desbloqueado ? AppColors.amarillo : Colors.black12,
                            width: 3,
                          ),
                        ),
                        child: Center(
                          child: desbloqueado
                              ? Text(
                                  ProgressService.stickers[index],
                                  style: const TextStyle(fontSize: 64),
                                )
                              : const Icon(Icons.lock_rounded, size: 54, color: Colors.black26),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
