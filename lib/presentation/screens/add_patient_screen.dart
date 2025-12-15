import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:drift/drift.dart' show Value;

import 'package:psitech_peru/di/injection_container.dart';
import 'package:psitech_peru/features/patients/presentation/bloc/add_new_patient_bloc.dart';

class AddPatientScreen extends StatelessWidget {
  const AddPatientScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AddNewPatientBloc>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Añadir Nuevo Paciente')),
        body: BlocListener<AddNewPatientBloc, AddNewPatientState>(
          listener: (context, state) {
            if (state is AddNewPatientSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('¡Paciente guardado!'), backgroundColor: Colors.green),
              );
              if (context.canPop()) context.pop();
            } else if (state is AddNewPatientError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error: ${state.message}'), backgroundColor: Colors.red),
              );
            }
          },
          child: const AddPatientForm(),
        ),
      ),
    );
  }
}

class AddPatientForm extends StatefulWidget {
  const AddPatientForm({super.key});

  @override
  State<AddPatientForm> createState() => _AddPatientFormState();
}

class _AddPatientFormState extends State<AddPatientForm> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _dniController = TextEditingController();
  DateTime? _birthDate;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _dniController.dispose();
    super.dispose();
  }

  void _savePatient() {
    if (_formKey.currentState!.validate()) {
      context.read<AddNewPatientBloc>().add(SaveNewPatient(
            firstName: _firstNameController.text,
            lastName: _lastNameController.text,
            dni: _dniController.text,
            birthDate: _birthDate,
          ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            controller: _firstNameController,
            decoration: const InputDecoration(labelText: 'Nombres'),
            validator: (v) => v!.isEmpty ? 'Campo requerido' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _lastNameController,
            decoration: const InputDecoration(labelText: 'Apellidos'),
            validator: (v) => v!.isEmpty ? 'Campo requerido' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _dniController,
            decoration: const InputDecoration(labelText: 'DNI'),
            validator: (v) => v!.isEmpty ? 'Campo requerido' : null,
          ),
          const SizedBox(height: 16),
          // TODO: Add Date Picker for birthDate
          const SizedBox(height: 32),
          ElevatedButton(onPressed: _savePatient, child: const Text('Guardar Paciente')),
        ],
      ),
    );
  }
}
