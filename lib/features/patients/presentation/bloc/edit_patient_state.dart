part of 'edit_patient_bloc.dart';

@immutable
abstract class EditPatientState extends Equatable {
  const EditPatientState();

  @override
  List<Object> get props => [];
}

class EditPatientInitial extends EditPatientState {}

class EditPatientLoading extends EditPatientState {}

class EditPatientSuccess extends EditPatientState {}

class EditPatientError extends EditPatientState {
  final String message;
  const EditPatientError(this.message);

  @override
  List<Object> get props => [message];
}
