import 'package:flutter/material.dart';

class TestResultDetailScreen extends StatelessWidget {
  const TestResultDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text('Detalle del Resultado', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color(0xFFF8F9FD),
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        actions: [
          IconButton(
            icon: const Icon(Icons.visibility_off_outlined, color: Colors.black),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Título Grande
            const Text(
              'Inventario de\nDepresión de Beck',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, height: 1.2),
            ),
            const SizedBox(height: 8),
            Text('Realizado el: 15 de Octubre, 2023', style: TextStyle(color: Colors.grey[600], fontSize: 14)),
            
            const SizedBox(height: 24),
            
            // Sección Puntuación
            const Text('Puntuación y Diagnóstico', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Puntuación Total: 25', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 15, color: Colors.black87),
                      children: [
                        const TextSpan(text: 'Diagnóstico: ', style: TextStyle(fontWeight: FontWeight.bold)),
                        TextSpan(text: 'Depresión Moderada', style: TextStyle(color: Colors.blueGrey[400])),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Basado en los puntos de corte estandarizados para el Inventario de Depresión de Beck.',
                    style: TextStyle(color: Colors.blueGrey[300], height: 1.5),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Sección Interpretación
            const Text('Interpretación del Psicólogo', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                'El paciente muestra síntomas consistentes con un cuadro de depresión moderada, destacando una anhedonia marcada y dificultades en la concentración. Se recomienda iniciar intervención cognitivo-conductual...',
                style: TextStyle(color: Colors.blueGrey[400], height: 1.6, fontSize: 15),
              ),
            ),

            const SizedBox(height: 30),

            // Botones de Acción
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.edit, size: 18, color: Colors.white),
                label: const Text('Editar Resultado', style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1976D2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.delete_outline, size: 18, color: Colors.redAccent),
                label: const Text('Eliminar Resultado', style: TextStyle(color: Colors.redAccent)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.redAccent), // Borde rojo suave
                  backgroundColor: const Color(0xFFFEECEC), // Fondo rojizo muy suave
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}