// lib/config/app_theme.dart

import 'package:flutter/material.dart';

class AppTheme {
  // 🎨 Tema Claro
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
    ),
    // Usamos colorScheme para la mayoría de los colores
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.light,
    ),
    // Puedes definir aquí las fuentes, estilos de texto, etc.
    textTheme: const TextTheme(
      headlineMedium: TextStyle(color: Colors.black87),
    ),
  );

  // 🌙 Tema Oscuro
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: Colors.indigo,
    scaffoldBackgroundColor: Colors.black,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.indigo,
      foregroundColor: Colors.white,
    ),
    // Usamos colorScheme para la mayoría de los colores
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: Brightness.dark,
    ),
    // Estilo de texto ajustado para fondo oscuro
    textTheme: const TextTheme(
      headlineMedium: TextStyle(color: Colors.white70),
    ),
  );
}