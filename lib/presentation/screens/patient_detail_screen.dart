import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:printing/printing.dart';
import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/di/injection_container.dart';
import 'package:psitech_peru/features/patients/presentation/bloc/patient_detail_bloc.dart';

class PatientDetailScreen extends StatelessWidget {
  final int patientId;
  const PatientDetailScreen({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PatientDetailBloc>()..add(LoadPatientDetail(patientId)),
      child: BlocConsumer<PatientDetailBloc, PatientDetailState>(
        listener: (context, state) {
          if (state is PatientDetailReportGenerated) {
            Printing.layoutPdf(onLayout: (_) => state.pdfData);
          }
          if (state is PatientDetailDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Paciente desactivado'), backgroundColor: Colors.orange),
            );
            context.go('/patients'); // Regresar a la lista
          }
          if (state is PatientDetailError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            body: _buildBody(context, state),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, PatientDetailState state) {
    if (state is PatientDetailLoading || state is PatientDetailInitial) {
      return const Center(child: CircularProgressIndicator());
    } else if (state is PatientDetailLoaded) {
      final patient = state.patient;
      final tests = state.tests;
      return _buildPatientDetailBody(context, patient, tests);
    }
    return const Center(child: Text('No se pudo cargar la información del paciente.'));
  }

  Widget _buildPatientDetailBody(BuildContext context, Patient patient, List<TestResult> tests) {
    return CustomScrollView(
      slivers: <Widget>[
        SliverAppBar(
          pinned: true,
          expandedHeight: 250.0,
          flexibleSpace: FlexibleSpaceBar(
            title: Text('${patient.firstName} ${patient.lastName}'),
            background: const FlutterLogo(), // Placeholder for a background image
          ),
          actions: [
            IconButton(icon: const Icon(Icons.picture_as_pdf_outlined), onPressed: () => context.read<PatientDetailBloc>().add(GeneratePatientReport())),
            IconButton(icon: const Icon(Icons.edit), onPressed: () => context.go('/patients/${patient.id}/edit', extra: patient)),
            IconButton(icon: const Icon(Icons.delete_outline, color: Colors.red), onPressed: () => _showDeleteConfirmationDialog(context, patient.id)),
          ],
        ),
        SliverList(
          delegate: SliverChildListDelegate([
            _buildInfoCard(patient),
            _buildTestsCard(context, patient, tests),
          ]),
        ),
      ],
    );
  }

  void _showDeleteConfirmationDialog(BuildContext context, int patientId) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('¿Desactivar Paciente?'),
          content: const Text('Esta acción marcará al paciente como inactivo. ¿Estás seguro?'),
          actions: <Widget>[
            TextButton(child: const Text('Cancelar'), onPressed: () => Navigator.of(dialogContext).pop()),
            TextButton(
              child: const Text('Desactivar', style: TextStyle(color: Colors.red)),
              onPressed: () {
                context.read<PatientDetailBloc>().add(DeletePatient(patientId));
                Navigator.of(dialogContext).pop();
              },
            ),
          ],
        );
      },
    );
  }
  
  Widget _buildInfoCard(Patient patient) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Información Personal', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const Divider(height: 20),
            _InfoRow(label: 'DNI', value: patient.dni),
            _InfoRow(label: 'Fecha de Nac.', value: patient.birthDate != null ? DateFormat.yMMMd('es').format(patient.birthDate!) : 'No especificado'),
            _InfoRow(label: 'Notas', value: patient.notes ?? 'Sin notas'),
          ],
        ),
      ),
    );
  }

  Widget _buildTestsCard(BuildContext context, Patient patient, List<TestResult> tests) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          ListTile(
            title: const Text('Resultados de Tests', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            trailing: IconButton(
              icon: const Icon(Icons.add, color: Colors.blue),
              onPressed: () => context.go('/patients/${patient.id}/add-test'),
            ),
          ),
          if (tests.isEmpty)
            const Padding(
              padding: EdgeInsets.only(bottom: 16.0),
              child: Text('Aún no hay tests registrados.'),
            )
          else
            ...tests.map((test) => ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: Text(test.testName),
                  subtitle: Text('Puntaje: ${test.score}'),
                  trailing: Text(DateFormat.yMMMd('es').format(test.testDate)),
                  onTap: () => context.go('/tests/${test.id}'),
                )),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Text('$label:', style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(width: 8),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
