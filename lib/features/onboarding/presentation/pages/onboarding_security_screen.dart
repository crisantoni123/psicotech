import 'package:flutter/material.dart';

class OnboardingSecurityScreen extends StatelessWidget {
  const OnboardingSecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const Spacer(),
              Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  color: const Color(0xFFD6E6FA), // Light blue background
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.security_rounded,
                  size: 80,
                  color: Color(0xFF1E88E5), // Main blue color
                ),
              ),
              const SizedBox(height: 40),
              const Text(
                'Tus datos seguros y privados',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Protegemos tu información con encriptación local avanzada y sincronización segura para garantizar la máxima confidencialidad.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                  height: 1.5,
                ),
              ),
              const Spacer(),
              const SizedBox(height: 150), // Reserve space for buttons
            ],
          ),
        ),
      ),
    );
  }
}
