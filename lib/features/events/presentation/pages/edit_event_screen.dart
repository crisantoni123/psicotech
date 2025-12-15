import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/di/injection_container.dart';
import '../bloc/event_bloc.dart';

class EditEventScreen extends StatelessWidget {
  final Event event;
  const EditEventScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<EventBloc>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Editar Evento')),
        body: BlocListener<EventBloc, EventState>(
          listener: (context, state) {
            if (state is EventSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('¡Evento actualizado!'), backgroundColor: Colors.green),
              );
              if (context.canPop()) context.pop();
            } else if (state is EventError) { // <-- ESTADO CORREGIDO
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error: ${state.message}'), backgroundColor: Colors.red),
              );
            }
          },
          child: EditEventForm(event: event),
        ),
      ),
    );
  }
}

class EditEventForm extends StatefulWidget {
  final Event event;
  const EditEventForm({super.key, required this.event});

  @override
  State<EditEventForm> createState() => _EditEventFormState();
}

class _EditEventFormState extends State<EditEventForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _locationController;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.event.title);
    _descriptionController = TextEditingController(text: widget.event.description);
    _locationController = TextEditingController(text: widget.event.location);
    _selectedDate = widget.event.date;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _updateEvent() {
    if (_formKey.currentState!.validate()) {
      // Parámetros nombrados corregidos
      context.read<EventBloc>().add(UpdateEvent(
            id: widget.event.id,
            title: _titleController.text,
            description: _descriptionController.text,
            date: _selectedDate,
            location: _locationController.text,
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
            controller: _titleController,
            decoration: const InputDecoration(labelText: 'Título del Evento'),
            validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            readOnly: true,
            decoration: const InputDecoration(labelText: 'Fecha'),
            controller: TextEditingController(text: DateFormat.yMMMd('es').format(_selectedDate)),
            onTap: () async {
              final pickedDate = await showDatePicker(context: context, initialDate: _selectedDate, firstDate: DateTime(2000), lastDate: DateTime(2101));
              if (pickedDate != null) setState(() => _selectedDate = pickedDate);
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _descriptionController,
            decoration: const InputDecoration(labelText: 'Descripción (Opcional)'),
            maxLines: 3,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _locationController,
            decoration: const InputDecoration(labelText: 'Ubicación (Opcional)'),
          ),
          const SizedBox(height: 32),
          ElevatedButton(onPressed: _updateEvent, child: const Text('Actualizar Evento')),
        ],
      ),
    );
  }
}
