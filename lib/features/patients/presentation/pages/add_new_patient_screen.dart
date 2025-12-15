import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../di/injection_container.dart';
import '../bloc/add_new_patient_bloc.dart';

class AddNewPatientScreen extends StatelessWidget {
  const AddNewPatientScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AddNewPatientBloc>(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        appBar: AppBar(
          title: const Text('Añadir Nuevo Paciente', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
        ),
        body: BlocListener<AddNewPatientBloc, AddNewPatientState>(
          listener: (context, state) {
            if (state is AddNewPatientSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('¡Paciente guardado!'), backgroundColor: Colors.green),
              );
              if (context.canPop()) {
                context.pop();
              }
            } else if (state is AddNewPatientError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error: ${state.message}'), backgroundColor: Colors.red),
              );
            }
          },
          child: const AddNewPatientForm(),
        ),
      ),
    );
  }
}

class AddNewPatientForm extends StatefulWidget {
  const AddNewPatientForm({super.key});

  @override
  State<AddNewPatientForm> createState() => _AddNewPatientFormState();
}

class _AddNewPatientFormState extends State<AddNewPatientForm> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _dniController = TextEditingController();
  DateTime? _selectedDate;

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
            birthDate: _selectedDate,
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
              _buildTextField(_firstNameController, 'Nombre(s)'),
              const SizedBox(height: 16),
              _buildTextField(_lastNameController, 'Apellido(s)'),
              const SizedBox(height: 16),
              _buildTextField(_dniController, 'DNI'),
              const SizedBox(height: 16),
              TextFormField(
                readOnly: true,
                decoration: _inputDecoration('Fecha de Nacimiento', const Icon(Icons.calendar_today)),
                onTap: () async {
                   final DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate ?? DateTime.now(),
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                  );
                  if (picked != null && picked != _selectedDate) {
                    setState(() => _selectedDate = picked);
                  }
                },
                controller: TextEditingController(
                  text: _selectedDate == null ? '' : DateFormat.yMMMd('es').format(_selectedDate!),
                ),
              ),
              const SizedBox(height: 100), // Space for the button
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(16.0),
              width: double.infinity,
              child: BlocBuilder<AddNewPatientBloc, AddNewPatientState>(
                builder: (context, state) {
                  return ElevatedButton(
                    onPressed: state is AddNewPatientLoading ? null : _savePatient,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: Theme.of(context).primaryColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: state is AddNewPatientLoading 
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Guardar Paciente', style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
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
        )
    );
  }
}
