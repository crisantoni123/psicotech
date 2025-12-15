part of 'add_new_patient_bloc.dart';

@immutable
abstract class AddNewPatientEvent extends Equatable {
  const AddNewPatientEvent();

  @override
  List<Object> get props => [];
}

class SaveNewPatient extends AddNewPatientEvent {
  final String firstName;
  final String lastName;
  final String dni;
  final DateTime? birthDate;

  const SaveNewPatient({
    required this.firstName,
    required this.lastName,
    required this.dni,
    this.birthDate,
  });

  @override
  List<Object> get props => [firstName, lastName, dni];
}
