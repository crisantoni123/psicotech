import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../di/injection_container.dart';
import '../../../../data/local/app_database.dart'; // <-- ¡IMPORT CRÍTICO AÑADIDO!
import '../bloc/add_new_appointment_bloc.dart';

class AddNewAppointmentScreen extends StatelessWidget {
  const AddNewAppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AddNewAppointmentBloc>()..add(LoadInitialData()),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        appBar: AppBar(
          title: const Text('Nueva Cita', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
        ),
        body: BlocListener<AddNewAppointmentBloc, AddNewAppointmentState>(
          listener: (context, state) {
            if (state is AddNewAppointmentSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('¡Cita guardada!'), backgroundColor: Colors.green, duration: Duration(seconds: 1)),
              );
              Future.delayed(const Duration(milliseconds: 1500), () {
                if (context.canPop()) context.pop();
              });
            } else if (state is AddNewAppointmentError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message), backgroundColor: Colors.red),
              );
            }
          },
          child: const AddNewAppointmentForm(),
        ),
      ),
    );
  }
}

class AddNewAppointmentForm extends StatefulWidget {
  const AddNewAppointmentForm({super.key});

  @override
  State<AddNewAppointmentForm> createState() => _AddNewAppointmentFormState();
}

class _AddNewAppointmentFormState extends State<AddNewAppointmentForm> {
  final _formKey = GlobalKey<FormState>();
  Patient? _selectedPatient;
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _saveAppointment() {
    if (_formKey.currentState!.validate()) {
      context.read<AddNewAppointmentBloc>().add(SaveNewAppointment(
            patientId: _selectedPatient!.id, // Drift usa ID numérico
            date: DateTime(
              _selectedDate.year,
              _selectedDate.month,
              _selectedDate.day,
              _selectedTime.hour,
              _selectedTime.minute,
            ),
            notes: _notesController.text,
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
              BlocBuilder<AddNewAppointmentBloc, AddNewAppointmentState>(
                builder: (context, state) {
                  if (state is AddNewAppointmentFormReady) {
                    return DropdownButtonFormField<Patient>(
                      decoration: _inputDecoration('Paciente', const Icon(Icons.person_outline)),
                      value: _selectedPatient,
                      items: state.patients.map((patient) {
                        return DropdownMenuItem<Patient>(
                          value: patient,
                          child: Text('${patient.firstName} ${patient.lastName}'),
                        );
                      }).toList(),
                      onChanged: (patient) => setState(() => _selectedPatient = patient),
                      validator: (value) => value == null ? 'Seleccione un paciente' : null,
                    );
                  } else if (state is AddNewAppointmentError) {
                    return Text(state.message, style: const TextStyle(color: Colors.red));
                  }
                  return const Center(child: CircularProgressIndicator());
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                readOnly: true,
                decoration: _inputDecoration('Fecha', const Icon(Icons.calendar_today)),
                controller: TextEditingController(text: DateFormat.yMMMd('es').format(_selectedDate)),
                onTap: () async {
                  final pickedDate = await showDatePicker(context: context, initialDate: _selectedDate, firstDate: DateTime.now(), lastDate: DateTime(2101));
                  if (pickedDate != null) setState(() => _selectedDate = pickedDate);
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                readOnly: true,
                decoration: _inputDecoration('Hora', const Icon(Icons.access_time)),
                controller: TextEditingController(text: _selectedTime.format(context)),
                onTap: () async {
                  final pickedTime = await showTimePicker(context: context, initialTime: _selectedTime);
                  if (pickedTime != null) setState(() => _selectedTime = pickedTime);
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _notesController,
                decoration: _inputDecoration('Motivo o Notas (Opcional)', null),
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
              child: BlocBuilder<AddNewAppointmentBloc, AddNewAppointmentState>(
                builder: (context, state) {
                  return ElevatedButton(
                    onPressed: state is AddNewAppointmentLoading ? null : _saveAppointment,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: Theme.of(context).primaryColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: state is AddNewAppointmentLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Guardar Cita', style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
                  );
                },
              ),
            ),
          ),
        ],
      ),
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
      ),
    );
  }
}
