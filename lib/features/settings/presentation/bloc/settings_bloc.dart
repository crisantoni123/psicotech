import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:psitech_peru/core/services/google_drive_service.dart';
import 'package:psitech_peru/features/auth/domain/repositories/auth_repository.dart';

part 'settings_event.dart';
part 'settings_state.dart';

@injectable
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final GoogleDriveService _googleDriveService;
  final AuthRepository _authRepository;

  SettingsBloc(this._googleDriveService, this._authRepository) : super(SettingsInitial()) {
    on<CreateBackup>((event, emit) async {
      emit(SettingsLoading('Creando copia de seguridad...'));
      try {
        await _googleDriveService.uploadBackup();
        emit(SettingsSuccess('¡Copia de seguridad creada con éxito en Google Drive!'));
      } catch (e) {
        emit(SettingsFailure(e.toString()));
      }
    });

    on<RestoreBackup>((event, emit) async {
      emit(SettingsLoading('Restaurando copia de seguridad...'));
      try {
        await _googleDriveService.downloadBackupAndRestore();
        emit(SettingsSuccess('¡Restauración completada! Por favor, reinicia la aplicación.'));
      } catch (e) {
        emit(SettingsFailure(e.toString()));
      }
    });

    on<SignOut>((event, emit) async {
      try {
        await _authRepository.signOut();
        // The navigation will be handled by a stream listener on the user state
      } catch (e) {
        emit(SettingsFailure(e.toString()));
      }
    });
  }
}
