import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:printing/printing.dart';

import 'package:psitech_peru/di/injection_container.dart';
import 'package:psitech_peru/features/reports/presentation/bloc/reports_bloc.dart';
import 'package:psitech_peru/data/local/app_database.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ReportsBloc>()..add(LoadReportsData()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Informes')),
        body: BlocConsumer<ReportsBloc, ReportsState>(
          listener: (context, state) {
            if (state is ReportsPdfGenerated) {
              Printing.layoutPdf(onLayout: (_) => state.pdfData);
            } else if (state is ReportsError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message), backgroundColor: Colors.red),
              );
            }
          },
          builder: (context, state) {
            if (state is ReportsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ReportsLoaded) {
              return _buildReportBody(context, state);
            }
            return const Center(child: Text('Cargando informes...'));
          },
        ),
      ),
    );
  }

  Widget _buildReportBody(BuildContext context, ReportsLoaded state) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Text('Resumen de Actividad', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _StatCard(title: 'Pacientes Activos', value: state.activePatients.toString())),
            const SizedBox(width: 16),
            Expanded(child: _StatCard(title: 'Sesiones Recientes', value: state.recentSessions.toString())),
          ],
        ),
        const SizedBox(height: 24),
        Text('Pacientes Recientes', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        ...state.recentPatients.map((patient) => ListTile(
              title: Text('${patient.firstName} ${patient.lastName}'),
              subtitle: Text(patient.dni),
              onTap: () => context.go('/patients/${patient.id}'),
            )),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: () => context.read<ReportsBloc>().add(GeneratePdfReport()),
          icon: const Icon(Icons.picture_as_pdf),
          label: const Text('Generar Reporte en PDF'),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  const _StatCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(value, style: Theme.of(context).textTheme.headlineMedium),
          ],
        ),
      ),
    );
  }
}
