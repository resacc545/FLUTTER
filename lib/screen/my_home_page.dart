import 'package:flutter/material.dart';

// 1. Importaciones corregidas: Usamos 'screens' y la importación relativa a '../'
import '../screen/login_screen.dart';
import '../screen/register_screen.dart';
import '../screen/config_page.dart';
import '../widgets/custom_theme_card.dart';

class MyHomePage extends StatefulWidget {
  final String title;
  // Recibe la función para cambiar el tema desde MyApp
  final Function(ThemeMode) onToggleTheme; 

  const MyHomePage({
    super.key,
    required this.title,
    required this.onToggleTheme,
  });

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Lógica del contador (mantenida de la plantilla)
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Determinar si actualmente estamos en modo oscuro
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          // Icono y Switch para alternar el modo
          Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
          Switch(
            value: isDarkMode,
            onChanged: (bool newValue) {
              widget.onToggleTheme(newValue ? ThemeMode.dark : ThemeMode.light);
            },
          ),
          const SizedBox(width: 10),
        ],
      ),
      
      // 1. INTEGRACIÓN DEL DRAWER
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            // Cabecera del Drawer (usa el color primario del tema)
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
              ),
              child: const Text(
                'Navegación & Temas',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            
            // Opción 1: Pantalla de Login (Hereda Tema Global)
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text('Iniciar Sesión'),
              onTap: () {
                Navigator.pop(context); // Cierra el drawer
                Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
              },
            ),

            // Opción 2: Pantalla de Registro (Hereda Tema Global)
            ListTile(
              leading: const Icon(Icons.person_add),
              title: const Text('Registro'),
              onTap: () {
                Navigator.pop(context); // Cierra el drawer
                Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterScreen()));
              },
            ),
            const Divider(),

            // Opción 3: Pantalla de Configuración (Tema Local/copyWith)
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Configuración (Tema Local)'),
              onTap: () {
                Navigator.pop(context); // Cierra el drawer
                Navigator.push(context, MaterialPageRoute(builder: (context) => const ConfigPage()));
              },
            ),
          ],
        ),
      ),
      // FIN DE LA INTEGRACIÓN DEL DRAWER
      
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Prueba el cambio de tema usando el Switch superior.',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Text(
              'Contador: $_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 30),
            
            // Widget que usa ThemeExtension para demostrar colores personalizados
            const Text(
              'DEMOSTRACIÓN DE THEME EXTENSION:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            // La referencia a CustomThemedCard ahora funciona gracias al import
            const CustomThemedCard(), 
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Incrementar Contador',
        child: const Icon(Icons.add),
      ),
    );
  }
}
