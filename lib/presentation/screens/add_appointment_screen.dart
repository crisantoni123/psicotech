import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:psitech_peru/di/injection_container.dart';
import 'package:psitech_peru/data/local/app_database.dart'; // <-- IMPORT CRÍTICO
import 'package:psitech_peru/features/calendar/presentation/bloc/add_new_appointment_bloc.dart';

class AddAppointmentScreen extends StatelessWidget {
  const AddAppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AddNewAppointmentBloc>()..add(LoadInitialData()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Nueva Cita')),
        body: BlocListener<AddNewAppointmentBloc, AddNewAppointmentState>(
          listener: (context, state) {
            if (state is AddNewAppointmentSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('¡Cita guardada!'), backgroundColor: Colors.green),
              );
              if (context.canPop()) context.pop();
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
      if (_selectedPatient == null) return; // Validación extra

      context.read<AddNewAppointmentBloc>().add(SaveNewAppointment(
            patientId: _selectedPatient!.id, // Lógica DRIFT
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
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          BlocBuilder<AddNewAppointmentBloc, AddNewAppointmentState>(
            builder: (context, state) {
              if (state is AddNewAppointmentFormReady) {
                return DropdownButtonFormField<Patient>(
                  decoration: const InputDecoration(labelText: 'Paciente'),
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
            decoration: const InputDecoration(labelText: 'Fecha', suffixIcon: Icon(Icons.calendar_today)),
            controller: TextEditingController(text: DateFormat.yMMMd('es').format(_selectedDate)),
            onTap: () async {
              final pickedDate = await showDatePicker(context: context, initialDate: _selectedDate, firstDate: DateTime.now(), lastDate: DateTime(2101));
              if (pickedDate != null) setState(() => _selectedDate = pickedDate);
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            readOnly: true,
            decoration: const InputDecoration(labelText: 'Hora', suffixIcon: Icon(Icons.access_time)),
            controller: TextEditingController(text: _selectedTime.format(context)),
            onTap: () async {
              final pickedTime = await showTimePicker(context: context, initialTime: _selectedTime);
              if (pickedTime != null) setState(() => _selectedTime = pickedTime);
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _notesController,
            decoration: const InputDecoration(labelText: 'Motivo o Notas (Opcional)'),
            maxLines: 4,
          ),
          const SizedBox(height: 32),
          ElevatedButton(onPressed: _saveAppointment, child: const Text('Guardar Cita')),
        ],
      ),
    );
  }
}
