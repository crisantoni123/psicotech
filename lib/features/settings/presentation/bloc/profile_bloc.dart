import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:drift/drift.dart';
import 'package:equatable/equatable.dart';

import '../../../../data/local/app_database.dart';
import '../../../../domain/repositories/user_repository.dart'; // <-- IMPORT CORREGIDO

part 'profile_event.dart';
part 'profile_state.dart';

@injectable
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final UserRepository _userRepository;

  ProfileBloc(this._userRepository) : super(ProfileInitial()) {
    on<LoadUserProfile>((event, emit) async {
      emit(ProfileLoading());
      try {
        final user = await _userRepository.getFirstUser();
        emit(ProfileLoaded(user));
      } catch (e) {
        emit(const ProfileError('No se pudo cargar el perfil de usuario.'));
      }
    });

    on<UpdateUserProfile>((event, emit) async {
      emit(ProfileLoading());
      try {
        final currentUser = await _userRepository.getFirstUser();

        // Usar el ID existente si hay un usuario, si no, se creará uno nuevo (id ausente).
        final userCompanion = UsersCompanion(
          id: currentUser != null ? Value(currentUser.id) : const Value.absent(),
          fullName: Value(event.fullName),
          email: Value(event.email),
          dni: Value(event.dni),
          birthDate: Value(event.birthDate),
          phone: Value(event.phone),
          professionalTitle: Value(event.professionalTitle),
        );

        await _userRepository.saveUser(userCompanion);
        emit(ProfileUpdateSuccess());
        add(LoadUserProfile()); // Recargar el perfil para mostrar los datos actualizados
      } catch (e) {
        emit(const ProfileError('No se pudo actualizar el perfil.'));
      }
    });
  }
}
