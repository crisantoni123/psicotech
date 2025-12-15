import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:psitech_peru/core/services/google_drive_service.dart';
import 'package:psitech_peru/di/injection_container.dart';
import 'package:psitech_peru/features/auth/presentation/bloc/auth_bloc.dart';

class ConfigurationScreen extends StatefulWidget {
  const ConfigurationScreen({super.key});

  @override
  State<ConfigurationScreen> createState() => _ConfigurationScreenState();
}

class _ConfigurationScreenState extends State<ConfigurationScreen> {
  bool _isSyncing = false;
  final GoogleDriveService _driveService = getIt<GoogleDriveService>();

  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: isError ? Colors.red : Colors.green,
    ));
  }

  Future<void> _onBackup() async {
    setState(() => _isSyncing = true);
    try {
      await _driveService.uploadBackup();
      _showSnackBar('Copia de seguridad subida con éxito.');
    } catch (e) {
      _showSnackBar('Error al subir la copia de seguridad: $e', isError: true);
    } finally {
      setState(() => _isSyncing = false);
    }
  }

  Future<void> _onRestore() async {
    setState(() => _isSyncing = true);
    try {
      await _driveService.downloadBackupAndRestore();
      _showSnackBar('Restauración completada. Reinicia la aplicación.');
    } catch (e) {
      _showSnackBar('Error al restaurar la copia de seguridad: $e', isError: true);
    } finally {
      setState(() => _isSyncing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configuración')),
      body: _isSyncing
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Sincronizando con Google Drive...'),
                ],
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                ListTile(
                  leading: const Icon(Icons.cloud_upload_outlined),
                  title: const Text('Copia de Seguridad'),
                  subtitle: const Text('Guardar los datos en Google Drive'),
                  onTap: _onBackup,
                ),
                ListTile(
                  leading: const Icon(Icons.cloud_download_outlined),
                  title: const Text('Restaurar Copia'),
                  subtitle: const Text('Restaurar datos desde Google Drive'),
                  onTap: _onRestore,
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: const Text('Cerrar Sesión', style: TextStyle(color: Colors.red)),
                  onTap: () {
                    context.read<AuthBloc>().add(SignOutRequested());
                  },
                ),
              ],
            ),
    );
  }
}
