part of 'profile_bloc.dart';

@immutable
abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object> get props => [];
}

class LoadUserProfile extends ProfileEvent {}

class UpdateUserProfile extends ProfileEvent {
  final String fullName;
  final String email;
  final String? dni;
  final DateTime? birthDate;
  final String? phone;
  final String? professionalTitle;

  const UpdateUserProfile({
    required this.fullName,
    required this.email,
    this.dni,
    this.birthDate,
    this.phone,
    this.professionalTitle,
  });
}
