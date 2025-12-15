part of 'add_new_patient_bloc.dart';

@immutable
abstract class AddNewPatientState extends Equatable {
  const AddNewPatientState();

  @override
  List<Object> get props => [];
}

class AddNewPatientInitial extends AddNewPatientState {}

class AddNewPatientLoading extends AddNewPatientState {}

class AddNewPatientSuccess extends AddNewPatientState {}

class AddNewPatientError extends AddNewPatientState {
  final String message;
  const AddNewPatientError(this.message);

  @override
  List<Object> get props => [message];
}
