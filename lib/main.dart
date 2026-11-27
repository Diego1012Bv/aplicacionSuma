import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens/menu_screen.dart';
import 'services/progress_service.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // En Android bloqueamos el juego en vertical. En Web la orientación la
  // controla el navegador y no se debe invocar SystemChrome para ello.
  if (!kIsWeb) {
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  }
  await ProgressService.instance.cargar();
  runApp(const FrutiSumasApp());
}

class FrutiSumasApp extends StatelessWidget {
  const FrutiSumasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fruti Sumas',
      debugShowCheckedModeBanner: false,
      theme: construirTema(),
      home: const MenuScreen(),
    );
  }
}
