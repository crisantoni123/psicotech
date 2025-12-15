import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:drift/drift.dart' show Value;

import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/di/injection_container.dart';
import '../bloc/colleague_bloc.dart';

class AddColleagueScreen extends StatelessWidget {
  const AddColleagueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<ColleagueBloc>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Añadir Colega')),
        body: BlocListener<ColleagueBloc, ColleagueState>(
          listener: (context, state) {
            if (state is ColleagueSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('¡Colega guardado!'), backgroundColor: Colors.green),
              );
              if (context.canPop()) context.pop();
            } else if (state is ColleagueError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error: ${state.message}'), backgroundColor: Colors.red),
              );
            }
          },
          child: const AddColleagueForm(),
        ),
      ),
    );
  }
}

class AddColleagueForm extends StatefulWidget {
  const AddColleagueForm({super.key});

  @override
  State<AddColleagueForm> createState() => _AddColleagueFormState();
}

class _AddColleagueFormState extends State<AddColleagueForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _specialtyController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _specialtyController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _saveColleague() {
    if (_formKey.currentState!.validate()) {
      final companion = ColleaguesCompanion(
        fullName: Value(_nameController.text),
        specialty: Value(_specialtyController.text),
        phone: Value(_phoneController.text),
        email: Value(_emailController.text),
      );
      context.read<ColleagueBloc>().add(AddColleague(companion));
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
          ElevatedButton(onPressed: _saveColleague, child: const Text('Guardar Colega')),
        ],
      ),
    );
  }
}
