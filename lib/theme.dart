import 'package:flutter/material.dart';

/// Paleta de colores vivos y amigables para niños de 4 a 6 años.
class AppColors {
  static const fondo = Color(0xFFFFF8E1);
  static const naranja = Color(0xFFFF9800);
  static const amarillo = Color(0xFFFFC928);
  static const verde = Color(0xFF4CAF50);
  static const azul = Color(0xFF42A5F5);
  static const morado = Color(0xFFAB47BC);
  static const rojo = Color(0xFFEF5350);
  static const texto = Color(0xFF3E2723);

  static const botonesRespuesta = [azul, verde, morado];
}

ThemeData construirTema() {
  final esquema = ColorScheme.fromSeed(
    seedColor: AppColors.naranja,
    surface: AppColors.fondo,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: esquema,
    scaffoldBackgroundColor: AppColors.fondo,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.fondo,
      foregroundColor: AppColors.texto,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.texto,
      ),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 42,
        fontWeight: FontWeight.bold,
        color: AppColors.texto,
      ),
      headlineMedium: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: AppColors.texto,
      ),
      titleLarge: TextStyle(
        fontSize: 27,
        fontWeight: FontWeight.bold,
        color: AppColors.texto,
      ),
      titleMedium: TextStyle(
        fontSize: 21,
        fontWeight: FontWeight.bold,
        color: AppColors.texto,
      ),
      bodyLarge: TextStyle(
        fontSize: 21,
        color: AppColors.texto,
      ),
    ),
  );
}
