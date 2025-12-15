part of 'add_new_appointment_bloc.dart';

@immutable
abstract class AddNewAppointmentEvent extends Equatable {
  const AddNewAppointmentEvent();

  @override
  List<Object> get props => [];
}

class LoadInitialData extends AddNewAppointmentEvent {}

class SaveNewAppointment extends AddNewAppointmentEvent {
  final int patientId;
  final DateTime date;
  final String? notes;

  const SaveNewAppointment({required this.patientId, required this.date, this.notes});

  @override
  List<Object> get props => [patientId, date];
}
