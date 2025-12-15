import 'package:flutter/material.dart';

// Esta pantalla será reemplazada por la lógica de redirección del GoRouter
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
