import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Bienvenido a PsiTech'),
            ElevatedButton(
              onPressed: () => context.go('/auth'),
              child: const Text('Comenzar'),
            ),
          ],
        ),
      ),
    );
  }
}
