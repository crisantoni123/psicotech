import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../di/injection_container.dart';
import '../../../../data/local/app_database.dart';
import '../bloc/patient_list_bloc.dart';

class PatientSelectionScreen extends StatelessWidget {
  const PatientSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // We can reuse the PatientListBloc to get all active patients
      create: (context) => getIt<PatientListBloc>()..add(LoadPatientList(statusFilter: 'Activos')),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Seleccionar Paciente'),
        ),
        body: BlocBuilder<PatientListBloc, PatientListState>(
          builder: (context, state) {
            if (state is PatientListLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is PatientListError) {
              return Center(child: Text('Error: ${state.message}'));
            } else if (state is PatientListLoaded) {
              if (state.patients.isEmpty) {
                return const Center(child: Text('No tienes pacientes activos para seleccionar.'));
              }
              return ListView.builder(
                itemCount: state.patients.length,
                itemBuilder: (context, index) {
                  final patient = state.patients[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ListTile(
                      title: Text('${patient.firstName} ${patient.lastName}'),
                      subtitle: Text('DNI: ${patient.dni}'),
                      onTap: () {
                        // When a patient is tapped, navigate to the add-test screen for them
                        context.go('/patients/${patient.id}/add-test');
                      },
                    ),
                  );
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
