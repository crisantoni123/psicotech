import 'package:flutter/material.dart';

class SessionHistoryScreen extends StatelessWidget {
  const SessionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Column(
          children: [
            Text('Ana García', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
            Text('Historial de Sesiones', style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _SessionCard(
            date: '15 de Julio, 2024 - 10:00 AM',
            title: 'Sesión de seguimiento sobre gestión de ansiedad',
            description: 'Se discutieron técnicas de respiración y se revisó el progreso con los ejercicios de mindfulness...',
          ),
          _SessionCard(
            date: '08 de Julio, 2024 - 11:30 AM',
            title: 'Revisión de Terapia Cognitivo-Conductual (TCC)',
            description: 'Introducción a los principios de la TCC. Se identificaron patrones de pensamiento negativos...',
          ),
          _SessionCard(
            date: '01 de Julio, 2024 - 10:00 AM',
            title: 'Exploración de historial familiar y laboral',
            description: 'Conversación sobre las dinámicas familiares y el entorno laboral actual de la paciente...',
          ),
        ],
      ),
      // Botón flotante azul
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF1976D2),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  final String date;
  final String title;
  final String description;

  const _SessionCard({required this.date, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.transparent), // Sin borde visible o muy sutil
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8, offset: const Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(date, style: const TextStyle(color: Color(0xFF1976D2), fontWeight: FontWeight.bold, fontSize: 12)),
              const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
            ],
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 8),
          Text(description, style: TextStyle(color: Colors.grey[600], height: 1.4, fontSize: 13), maxLines: 3, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}