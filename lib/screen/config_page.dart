import 'package:flutter/material.dart';

class ConfigPage extends StatelessWidget {
  const ConfigPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Obtener el tema global actual (claro u oscuro).
    final ThemeData globalTheme = Theme.of(context);

    // 2. Crear un nuevo Theme widget para aplicar un tema local modificado.
    return Theme(
      // Usamos copyWith para mantener la mayor parte del tema global,
      // pero sobrescribimos propiedades específicas.
      data: globalTheme.copyWith(
        // Anulación 1: Forzar el color de fondo del Scaffold a AMARILLO pálido
        // IGNORANDO el tema global (blanco o negro).
        scaffoldBackgroundColor: Colors.yellow.shade100,
        
        // Anulación 2: Cambiar el color de acento principal (primary)
        // localmente a NARANJA, sin importar el modo.
        colorScheme: globalTheme.colorScheme.copyWith(
          primary: Colors.orange,
          secondary: Colors.redAccent,
        ),
        
        // Anulación 3: Sobrescribir el estilo de texto para esta página.
        textTheme: globalTheme.textTheme.copyWith(
          titleLarge: const TextStyle(
              fontSize: 28, 
              fontWeight: FontWeight.bold, 
              color: Colors.brown // Color de texto local
          ),
        ),
      ),
      
      // El Scaffold y sus hijos usarán el tema local modificado.
      child: Scaffold(
        appBar: AppBar(title: const Text('Configuración (Tema Local)')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Este texto usará el textTheme modificado localmente (color marrón).
              Text(
                'Fondo Amarillo, Texto Marrón',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 20),
              // Este botón usará el color primario NARANJA.
              ElevatedButton(
                onPressed: () {},
                child: const Text('Botón Primario Local'),
              ),
              const SizedBox(height: 10),
              // Este FAB usaría el color secundario ROJO si estuviera en uso.
              FloatingActionButton.extended(
                onPressed: () {},
                label: const Text('FAB Local'),
                icon: const Icon(Icons.settings),
              ),
            ],
          ),
        ),
      ),
    );
  }
}