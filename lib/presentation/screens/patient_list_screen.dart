import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/di/injection_container.dart';
import 'package:psitech_peru/domain/entities/ordering_mode.dart';
import 'package:psitech_peru/features/patients/presentation/bloc/patient_list_bloc.dart';

class PatientListScreen extends StatelessWidget {
  const PatientListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PatientListBloc>()..add(const LoadPatientList()),
      child: const _PatientListView(),
    );
  }
}

class _PatientListView extends StatefulWidget {
  const _PatientListView();

  @override
  State<_PatientListView> createState() => _PatientListViewState();
}

class _PatientListViewState extends State<_PatientListView> {
  final _searchController = TextEditingController();
  String _currentStatusFilter = 'Todos';
  OrderingMode _currentSortBy = OrderingMode.none;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_dispatchLoadEvent);
  }

  void _dispatchLoadEvent() {
    context.read<PatientListBloc>().add(LoadPatientList(
        query: _searchController.text,
        statusFilter: _currentStatusFilter,
        sortBy: _currentSortBy));
  }

  @override
  void dispose() {
    _searchController.removeListener(_dispatchLoadEvent);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pacientes')),
      body: Column(
        children: [
          // TODO: Add search and filter UI here
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(hintText: 'Buscar por nombre, apellido o DNI', prefixIcon: Icon(Icons.search)),
            ),
          ),
          Expanded(
            child: BlocBuilder<PatientListBloc, PatientListState>(
              builder: (context, state) {
                if (state is PatientListLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is PatientListError) {
                  return Center(child: Text('Error: ${state.message}'));
                } else if (state is PatientListLoaded) {
                  if (state.patients.isEmpty) {
                    return const Center(child: Text('No se encontraron pacientes.'));
                  }
                  return ListView.builder(
                    itemCount: state.patients.length,
                    itemBuilder: (context, index) {
                      final patient = state.patients[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: ListTile(
                          leading: CircleAvatar(child: Text(patient.firstName[0])),
                          title: Text('${patient.firstName} ${patient.lastName}'),
                          subtitle: Text('DNI: ${patient.dni}'),
                          trailing: Icon(Icons.circle, color: patient.isActive ? Colors.green : Colors.grey, size: 12),
                          onTap: () => context.go('/patients/${patient.id}'),
                        ),
                      );
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/patients/add'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
