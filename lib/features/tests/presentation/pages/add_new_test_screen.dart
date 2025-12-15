import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../di/injection_container.dart';
import '../bloc/add_new_test_bloc.dart';

class AddNewTestScreen extends StatelessWidget {
  final int patientId;
  const AddNewTestScreen({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AddNewTestBloc>(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        appBar: AppBar(
          title: const Text('Añadir Nuevo Test', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
        ),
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
      child: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildTextField(_testNameController, 'Nombre del Test'),
              const SizedBox(height: 16),
              _buildTextField(_scoreController, 'Puntuación / Score'),
              const SizedBox(height: 16),
              TextFormField(
                controller: _diagnosisController,
                decoration: _inputDecoration('Diagnóstico / Observaciones (Opcional)', null),
                maxLines: 4,
              ),
              const SizedBox(height: 100), // Space for button
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(16.0),
              width: double.infinity,
              child: BlocBuilder<AddNewTestBloc, AddNewTestState>(
                builder: (context, state) {
                  return ElevatedButton(
                    onPressed: state is AddNewTestLoading ? null : _saveTest,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: Theme.of(context).primaryColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: state is AddNewTestLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Guardar Test', style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
    return TextFormField(
      controller: controller,
      decoration: _inputDecoration(label, null),
      validator: (value) => value!.isEmpty ? 'Este campo es requerido' : null,
    );
  }

  InputDecoration _inputDecoration(String label, Widget? suffixIcon) {
    return InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        suffixIcon: suffixIcon,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ));
  }
}
