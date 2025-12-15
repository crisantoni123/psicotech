import 'package:flutter/material.dart';

// Esta pantalla se reconstruirá como HomeDashboardScreen en la arquitectura final
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Dashboard (En reconstrucción)'),
      ),
    );
  }
}
