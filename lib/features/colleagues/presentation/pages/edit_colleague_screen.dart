import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:drift/drift.dart' show Value;

import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/di/injection_container.dart';
import '../bloc/colleague_bloc.dart';

class EditColleagueScreen extends StatelessWidget {
  final Colleague colleague;
  const EditColleagueScreen({super.key, required this.colleague});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<ColleagueBloc>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Editar Colega')),
        body: BlocListener<ColleagueBloc, ColleagueState>(
          listener: (context, state) {
            if (state is ColleagueSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('¡Colega actualizado!'), backgroundColor: Colors.green),
              );
              if (context.canPop()) context.pop();
            } else if (state is ColleagueError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error: ${state.message}'), backgroundColor: Colors.red),
              );
            }
          },
          child: EditColleagueForm(colleague: colleague),
        ),
      ),
    );
  }
}

class EditColleagueForm extends StatefulWidget {
  final Colleague colleague;
  const EditColleagueForm({super.key, required this.colleague});

  @override
  State<EditColleagueForm> createState() => _EditColleagueFormState();
}

class _EditColleagueFormState extends State<EditColleagueForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _specialtyController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.colleague.fullName);
    _specialtyController = TextEditingController(text: widget.colleague.specialty);
    _phoneController = TextEditingController(text: widget.colleague.phone);
    _emailController = TextEditingController(text: widget.colleague.email);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _specialtyController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _updateColleague() {
    if (_formKey.currentState!.validate()) {
      final companion = ColleaguesCompanion(
        id: Value(widget.colleague.id),
        fullName: Value(_nameController.text),
        specialty: Value(_specialtyController.text),
        phone: Value(_phoneController.text),
        email: Value(_emailController.text),
      );
      context.read<ColleagueBloc>().add(UpdateColleague(companion));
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
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Nombre Completo'),
            validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _specialtyController,
            decoration: const InputDecoration(labelText: 'Especialidad (Opcional)'),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _phoneController,
            decoration: const InputDecoration(labelText: 'Teléfono (Opcional)'),
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _emailController,
            decoration: const InputDecoration(labelText: 'Email (Opcional)'),
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 32),
          ElevatedButton(onPressed: _updateColleague, child: const Text('Actualizar Colega')),
        ],
      ),
    );
  }
}
