import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:psitech_peru/di/injection_container.dart';
import '../bloc/settings_bloc.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SettingsBloc>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Ajustes')),
        body: BlocConsumer<SettingsBloc, SettingsState>(
          listener: (context, state) {
            final scaffoldMessenger = ScaffoldMessenger.of(context);
            scaffoldMessenger.hideCurrentSnackBar();

            if (state is SettingsSuccess) {
              scaffoldMessenger.showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.green));
            } else if (state is SettingsFailure) {
              scaffoldMessenger.showSnackBar(SnackBar(content: Text(state.error), backgroundColor: Colors.red));
            } else if (state is SettingsLoading) {
              scaffoldMessenger.showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            return _buildSettingsList(context, state);
          },
        ),
      ),
    );
  }

  Widget _buildSettingsList(BuildContext context, SettingsState state) {
    final bool isLoading = state is SettingsLoading;

    return ListView(
      children: [
        ListTile(
          enabled: !isLoading,
          leading: const Icon(Icons.person_outline),
          title: const Text('Mi Perfil'),
          onTap: () => context.go('/profile'),
        ),
        ListTile(
          enabled: !isLoading,
          leading: const Icon(Icons.group_outlined),
          title: const Text('Red Profesional'),
          onTap: () => context.go('/colleagues'),
        ),
        ListTile(
          enabled: !isLoading,
          leading: const Icon(Icons.event_note_outlined),
          title: const Text('Mis Eventos'),
          onTap: () => context.go('/events'),
        ),
        const Divider(),
        const ListTile(title: Text('Sincronización', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent))),
        ListTile(
          enabled: !isLoading,
          leading: const Icon(Icons.cloud_upload_outlined),
          title: const Text('Crear copia de seguridad'),
          subtitle: const Text('Guarda tus datos en Google Drive'),
          onTap: () => context.read<SettingsBloc>().add(CreateBackup()),
        ),
        ListTile(
          enabled: !isLoading,
          leading: const Icon(Icons.cloud_download_outlined),
          title: const Text('Restaurar copia de seguridad'),
          subtitle: const Text('Recupera tus datos desde Google Drive'),
          onTap: () => _showRestoreConfirmationDialog(context),
        ),
        const Divider(),
        ListTile(
          enabled: !isLoading,
          leading: Icon(Icons.logout, color: Colors.red[400]),
          title: Text('Cerrar Sesión', style: TextStyle(color: Colors.red[400])),
          onTap: () => context.read<SettingsBloc>().add(SignOut()),
        ),
      ],
    );
  }

  void _showRestoreConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('¿Restaurar Copia de Seguridad?'),
          content: const Text('¡Atención! Esta acción reemplazará todos los datos locales actuales con la copia guardada en Google Drive. ¿Estás seguro de que quieres continuar?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancelar'),
              onPressed: () => Navigator.of(dialogContext).pop(),
            ),
            TextButton(
              child: const Text('Restaurar', style: TextStyle(color: Colors.red)),
              onPressed: () {
                Navigator.of(dialogContext).pop();
                context.read<SettingsBloc>().add(RestoreBackup());
              },
            ),
          ],
        );
      },
    );
  }
}
