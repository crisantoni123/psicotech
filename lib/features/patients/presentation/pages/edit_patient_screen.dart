import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:psitech_peru/data/patient.dart'; // <-- Modelo Hive
import 'package:psitech_peru/di/injection_container.dart';
import 'package:psitech_peru/features/patients/presentation/bloc/edit_patient_bloc.dart';

class EditPatientScreen extends StatelessWidget {
  final Patient patient;
  const EditPatientScreen({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<EditPatientBloc>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Editar Paciente')),
        body: BlocListener<EditPatientBloc, EditPatientState>(
          listener: (context, state) {
            if (state is EditPatientSuccess) {
              if (context.canPop()) context.pop();
            } else if (state is EditPatientError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message), backgroundColor: Colors.red),
              );
            }
          },
          child: EditPatientForm(patient: patient),
        ),
      ),
    );
  }
}

class EditPatientForm extends StatefulWidget {
  final Patient patient;
  const EditPatientForm({super.key, required this.patient});

  @override
  State<EditPatientForm> createState() => _EditPatientFormState();
}

class _EditPatientFormState extends State<EditPatientForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _dniController;
  // ... otros controllers

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController(text: widget.patient.firstName);
    _lastNameController = TextEditingController(text: widget.patient.lastName);
    _dniController = TextEditingController(text: widget.patient.dni);
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _dniController.dispose();
    super.dispose();
  }

  void _updatePatient() {
    if (_formKey.currentState!.validate()) {
      final updatedPatient = widget.patient;
      updatedPatient.firstName = _firstNameController.text;
      updatedPatient.lastName = _lastNameController.text;
      updatedPatient.dni = _dniController.text;

      context.read<EditPatientBloc>().add(UpdatePatient(updatedPatient));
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
          ),
           TextFormField(
            controller: _lastNameController,
            decoration: const InputDecoration(labelText: 'Apellidos'),
          ),
           TextFormField(
            controller: _dniController,
            decoration: const InputDecoration(labelText: 'DNI'),
          ),
          ElevatedButton(
            onPressed: _updatePatient,
            child: const Text('Guardar Cambios'),
          ),
        ],
      ),
    );
  }
}
