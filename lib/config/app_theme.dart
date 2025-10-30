// lib/config/app_theme.dart

import 'package:flutter/material.dart';
// 1. Corrección del import: Usa un import relativo ya que ambos archivos están en 'config/'
import 'theme_extension.dart'; 
// Asegúrate de que tu CustomBrandColors se llame CustomBrandColors en theme_extension.dart

class AppTheme {
  // 🎨 Tema Claro
  static final ThemeData lightTheme = ThemeData( 
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    // ... resto de ThemeData
    
    extensions: const <ThemeExtension<dynamic>>[
      CustomBrandColors(
        brandCardBackground: Color(0xFFE0F7FA), // Azul pálido para claro
        // 2. Corrección del valor: Eliminado el '0xFF' duplicado
        brandAccentText: Color(0xFF004D40),    // Verde oscuro para texto
      ),
      // Si añades más extensiones, irían aquí. 
      // Si no, la lista se cierra correctamente.
    ],
  );

  // 🌙 Tema Oscuro
  static final ThemeData darkTheme = ThemeData( 
    brightness: Brightness.dark,
    primaryColor: Colors.indigo,
    // ... resto de ThemeData
    
    extensions: const <ThemeExtension<dynamic>>[
      CustomBrandColors(
        brandCardBackground: Color(0xFF263238), // Gris oscuro para oscuro
        brandAccentText: Color(0xFF80CBC4),    // Verde claro para texto
      ),
      // La lista se cierra aquí. No se necesita un '[]' vacío extra.
    ],
  );
}