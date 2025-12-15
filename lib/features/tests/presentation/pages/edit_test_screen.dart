import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/di/injection_container.dart';
import '../bloc/edit_test_bloc.dart';

class EditTestScreen extends StatelessWidget {
  final TestResult testResult;
  const EditTestScreen({super.key, required this.testResult});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<EditTestBloc>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Editar Resultado de Test')),
        body: BlocListener<EditTestBloc, EditTestState>(
          listener: (context, state) {
            if (state is EditTestSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('¡Test actualizado!'), backgroundColor: Colors.green),
              );
              if (context.canPop()) context.pop();
            } else if (state is EditTestError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message), backgroundColor: Colors.red),
              );
            }
          },
          child: EditTestForm(testResult: testResult),
        ),
      ),
    );
  }
}

class EditTestForm extends StatefulWidget {
  final TestResult testResult;
  const EditTestForm({super.key, required this.testResult});

  @override
  State<EditTestForm> createState() => _EditTestFormState();
}

class _EditTestFormState extends State<EditTestForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _testNameController;
  late TextEditingController _scoreController;
  late TextEditingController _diagnosisController;

  @override
  void initState() {
    super.initState();
    _testNameController = TextEditingController(text: widget.testResult.testName);
    _scoreController = TextEditingController(text: widget.testResult.score);
    _diagnosisController = TextEditingController(text: widget.testResult.diagnosis);
  }

  @override
  void dispose() {
    _testNameController.dispose();
    _scoreController.dispose();
    _diagnosisController.dispose();
    super.dispose();
  }

  void _updateTest() {
    if (_formKey.currentState!.validate()) {
      // Llamada al evento corregida, incluyendo el testDate
      context.read<EditTestBloc>().add(UpdateTest(
            testId: widget.testResult.id,
            testName: _testNameController.text,
            score: _scoreController.text,
            diagnosis: _diagnosisController.text,
            testDate: widget.testResult.testDate, // <-- PARÁMETRO AÑADIDO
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
          Text('Fecha del Test: ${DateFormat.yMMMd('es').format(widget.testResult.testDate)}', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 24),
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
          ElevatedButton(onPressed: _updateTest, child: const Text('Actualizar Test')),
        ],
      ),
    );
  }
}
