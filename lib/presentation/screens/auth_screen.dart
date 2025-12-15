import 'package:flutter/material.dart';
import 'package:psitech_peru/presentation/screens/configuration_screen.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.login),
          label: const Text('Sign in with Google'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
          onPressed: () {
            // AQUÍ IRÍA TU LÓGICA REAL DE GOOGLE SIGN-IN
            // Por ahora, simulamos que el login es exitoso y navegamos:
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const ConfigurationScreen()),
            );
          },
        ),
      ),
    );
  }
}
