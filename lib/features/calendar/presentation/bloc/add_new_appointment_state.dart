part of 'add_new_appointment_bloc.dart';

// Este estado ahora usa la clase Patient generada por Drift.

abstract class AddNewAppointmentState extends Equatable {
  const AddNewAppointmentState();

  @override
  List<Object> get props => [];
}

class AddNewAppointmentInitial extends AddNewAppointmentState {}

class AddNewAppointmentLoading extends AddNewAppointmentState {}

class AddNewAppointmentFormReady extends AddNewAppointmentState {
  final List<Patient> patients;
  const AddNewAppointmentFormReady(this.patients);

  @override
  List<Object> get props => [patients];
}

class AddNewAppointmentSuccess extends AddNewAppointmentState {}

class AddNewAppointmentError extends AddNewAppointmentState {
  final String message;
  const AddNewAppointmentError(this.message);

  @override
  List<Object> get props => [message];
}
