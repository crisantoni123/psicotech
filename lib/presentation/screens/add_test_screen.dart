import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:psitech_peru/di/injection_container.dart';
import 'package:psitech_peru/features/tests/presentation/bloc/add_new_test_bloc.dart';

class AddTestScreen extends StatelessWidget {
  final int patientId;
  const AddTestScreen({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AddNewTestBloc>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Añadir Nuevo Test')),
        body: BlocListener<AddNewTestBloc, AddNewTestState>(
          listener: (context, state) {
            if (state is AddNewTestSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('¡Test guardado!'), backgroundColor: Colors.green),
              );
              if (context.canPop()) context.pop();
            } else if (state is AddNewTestError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error: ${state.message}'), backgroundColor: Colors.red),
              );
            }
          },
          child: AddNewTestForm(patientId: patientId),
        ),
      ),
    );
  }
}

class AddNewTestForm extends StatefulWidget {
  final int patientId;
  const AddNewTestForm({super.key, required this.patientId});

  @override
  State<AddNewTestForm> createState() => _AddNewTestFormState();
}

class _AddNewTestFormState extends State<AddNewTestForm> {
  final _formKey = GlobalKey<FormState>();
  final _testNameController = TextEditingController();
  final _scoreController = TextEditingController();
  final _diagnosisController = TextEditingController();

  @override
  void dispose() {
    _testNameController.dispose();
    _scoreController.dispose();
    _diagnosisController.dispose();
    super.dispose();
  }

  void _saveTest() {
    if (_formKey.currentState!.validate()) {
      context.read<AddNewTestBloc>().add(SaveNewTestResult(
            patientId: widget.patientId,
            testName: _testNameController.text,
            score: _scoreController.text,
            diagnosis: _diagnosisController.text,
            testDate: DateTime.now(),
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
            controller: _testNameController,
            decoration: const InputDecoration(labelText: 'Nombre del Test'),
            validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _scoreController,
            decoration: const InputDecoration(labelText: 'Puntuación / Score'),
            validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _diagnosisController,
            decoration: const InputDecoration(labelText: 'Diagnóstico / Observaciones (Opcional)'),
            maxLines: 3,
          ),
          const SizedBox(height: 32),
          ElevatedButton(onPressed: _saveTest, child: const Text('Guardar Test')),
        ],
      ),
    );
  }
}
