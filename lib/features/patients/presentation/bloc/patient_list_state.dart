part of 'patient_list_bloc.dart';

@immutable
abstract class PatientListState extends Equatable {
  const PatientListState();

  @override
  List<Object> get props => [];
}

class PatientListInitial extends PatientListState {}

class PatientListLoading extends PatientListState {}

class PatientListLoaded extends PatientListState {
  final List<Patient> patients;
  const PatientListLoaded(this.patients);

  @override
  List<Object> get props => [patients];
}

class PatientListError extends PatientListState {
  final String message;
  const PatientListError(this.message);

  @override
  List<Object> get props => [message];
}
