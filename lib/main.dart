import 'package:flutter/material.dart';

// 1. Corregir la importación del tema
// Basado en tu estructura de archivos, está en lib/config/app_theme.dart
import 'config/app_theme.dart'; 

// 2. Importar la pantalla principal (asumimos que el archivo se llama my_home_page.dart, siguiendo la convención)
import 'screen/my_home_page.dart'; 

void main() {
  runApp(const MyApp());
}

// MyApp ahora es StatefulWidget para manejar el estado de ThemeMode
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Estado inicial del tema: Sistema o Claro
  ThemeMode _themeMode = ThemeMode.system;

  // Función que se pasa a HomePage para cambiar el tema
  void toggleTheme(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Theme App',
      // 3. Asignar los temas estáticos importados desde la clase AppTheme
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,

      // 4. Usar la variable de estado para controlar el modo
      themeMode: _themeMode,

      // 5. Pasar la función toggleTheme a HomePage
      home: MyHomePage(
        title: 'Flutter Theme Demo',
        onToggleTheme: toggleTheme,
      ),
    );
  }
}
