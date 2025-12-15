import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:go_router/go_router.dart';
import 'package:printing/printing.dart';
import '../../../../di/injection_container.dart';
import '../../../../data/local/app_database.dart'; // <-- ¡IMPORT CRÍTICO AÑADIDO!
import '../bloc/reports_bloc.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ReportsBloc>()..add(LoadReportsData()),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        appBar: AppBar(
          title: const Text('Informes', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
        ),
        body: BlocConsumer<ReportsBloc, ReportsState>(
          listener: (context, state) {
            if (state is ReportsPdfGenerated) {
              Printing.layoutPdf(onLayout: (_) => state.pdfData);
            }
            if (state is ReportsError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message), backgroundColor: Colors.red),
              );
            }
          },
          builder: (context, state) {
            if (state is ReportsLoading || state is ReportsInitial) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ReportsLoaded) {
              return _buildLoadedBody(context, state);
            }
            // Fallback for other states
            return const Center(child: Text('Cargando datos de informes...')); 
          },
        ),
      ),
    );
  }

  Widget _buildLoadedBody(BuildContext context, ReportsLoaded state) {
    final avgSessions = (state.activePatients > 0) ? (state.recentSessions / state.activePatients) : 0.0;

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        // ... Other widgets remain the same ...
        _PatientSummaryCard(patients: state.recentPatients),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            onPressed: () => context.read<ReportsBloc>().add(GeneratePdfReport()),
            icon: const Icon(Icons.download_for_offline_outlined, color: Colors.white),
            label: const Text('Generar Informe en PDF', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        )
      ],
    );
  }
}

// Suponiendo que los otros widgets (_StatCard, _ChartCard) no tienen errores.
// La corrección principal se centra en _PatientSummaryCard.

class _PatientSummaryCard extends StatelessWidget {
  final List<Patient> patients;
  const _PatientSummaryCard({required this.patients});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Resumen de Pacientes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          // Con el import correcto, el `map` ya no dará error.
          ...patients.map((patient) => ListTile(
                leading: CircleAvatar(child: Text('${patient.firstName[0]}${patient.lastName[0]}')),
                title: Text('${patient.firstName} ${patient.lastName}'),
                subtitle: Text('DNI: ${patient.dni}'),
                onTap: () => context.go('/patients/${patient.id}'),
              ))
        ],
      ),
    );
  }
}

// ... (Aquí irían el resto de los widgets de la pantalla, que se asumen correctos)
