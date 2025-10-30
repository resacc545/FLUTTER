import 'package:flutter/material.dart';
// ¡IMPORTANTE! Asegúrate de que esta ruta sea correcta para tu CustomBrandColors
// Si tu theme_extension.dart está en lib/config/, esta ruta debería funcionar.
import '../config/theme_extension.dart'; 

class CustomThemedCard extends StatelessWidget {
  const CustomThemedCard({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Acceder a la extensión personalizada ThemeExtension<CustomBrandColors>
    // Si la extensión no se encuentra, customColors será nulo.
    final customColors = Theme.of(context).extension<CustomBrandColors>();
    
    // 2. Definir los colores para la tarjeta, usando un color de fallback
    // si la extensión no proporciona uno (por seguridad).
    final Color cardBackgroundColor = customColors?.brandCardBackground ?? 
                                      Theme.of(context).cardColor; // Color por defecto si no se encuentra
    
    final Color cardTextColor = customColors?.brandAccentText ?? 
                                Theme.of(context).textTheme.bodyMedium!.color!; // Color por defecto si no se encuentra

    return Card(
      // Usamos el color de fondo definido en la extensión. 
      // Este color cambiará automáticamente con el tema (claro/oscuro).
      color: cardBackgroundColor,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min, // Para que la columna no ocupe todo el espacio vertical
          children: [
            Text(
              'Esta tarjeta demuestra ThemeExtension.',
              textAlign: TextAlign.center,
              style: TextStyle(
                // Usamos el color de texto definido en la extensión.
                color: cardTextColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'El fondo y el color del texto provienen directamente de CustomBrandColors, definidos en tu app_theme.dart.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
