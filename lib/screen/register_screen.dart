// lib/screens/register_screen.dart

import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Usuario'),
      ),
      body: const Center(
        child: Text('Formulario de Registro aquí. Heredará el tema global.'),
      ),
    );
  }
}