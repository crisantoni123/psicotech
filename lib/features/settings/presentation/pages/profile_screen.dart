import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../data/local/app_database.dart'; // <-- IMPORT CRÍTICO
import '../../../../di/injection_container.dart';
import '../bloc/profile_bloc.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProfileBloc>()..add(LoadUserProfile()), // <-- Evento corregido
      child: Scaffold(
        appBar: AppBar(title: const Text('Mi Perfil')),
        body: BlocConsumer<ProfileBloc, ProfileState>(
          listener: (context, state) {
            if (state is ProfileUpdateSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Perfil actualizado con éxito'), backgroundColor: Colors.green),
              );
            }
            if (state is ProfileError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message), backgroundColor: Colors.red),
              );
            }
          },
          builder: (context, state) {
            if (state is ProfileLoading || state is ProfileInitial) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ProfileLoaded) {
              return ProfileForm(user: state.user); // <-- Pasa el usuario al formulario
            } 
            return const Center(child: Text('No se pudo cargar el perfil.'));
          },
        ),
      ),
    );
  }
}

class ProfileForm extends StatefulWidget {
  final User? user;
  const ProfileForm({super.key, this.user});

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _fullNameController;
  late TextEditingController _emailController;
  late TextEditingController _dniController;
  late TextEditingController _phoneController;
  late TextEditingController _titleController;
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _fullNameController = TextEditingController(text: widget.user?.fullName ?? '');
    _emailController = TextEditingController(text: widget.user?.email ?? '');
    _dniController = TextEditingController(text: widget.user?.dni ?? '');
    _phoneController = TextEditingController(text: widget.user?.phone ?? '');
    _titleController = TextEditingController(text: widget.user?.professionalTitle ?? '');
    _selectedDate = widget.user?.birthDate;
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      context.read<ProfileBloc>().add(UpdateUserProfile( // <-- Evento corregido
        fullName: _fullNameController.text,
        email: _emailController.text,
        dni: _dniController.text,
        phone: _phoneController.text,
        professionalTitle: _titleController.text,
        birthDate: _selectedDate,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildTextField(_fullNameController, 'Nombre Completo'),
          _buildTextField(_emailController, 'Email', keyboardType: TextInputType.emailAddress),
          _buildTextField(_dniController, 'DNI', keyboardType: TextInputType.number),
          _buildTextField(_phoneController, 'Teléfono', keyboardType: TextInputType.phone),
          _buildTextField(_titleController, 'Título Profesional'),
          TextFormField(
            readOnly: true,
            decoration: const InputDecoration(labelText: 'Fecha de Nacimiento', suffixIcon: Icon(Icons.calendar_today)),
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
          const SizedBox(height: 32),
          ElevatedButton(onPressed: _saveProfile, child: const Text('Guardar Cambios')),
        ],
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, {TextInputType? keyboardType}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
        keyboardType: keyboardType,
        validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
      ),
    );
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _dniController.dispose();
    _phoneController.dispose();
    _titleController.dispose();
    super.dispose();
  }
}
