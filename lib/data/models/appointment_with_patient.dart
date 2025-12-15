import 'package:equatable/equatable.dart';
import 'package:psitech_peru/data/local/app_database.dart';

// Modelo personalizado para combinar una Cita con su Paciente.
class AppointmentWithPatient extends Equatable {
  final Appointment appointment;
  final Patient patient;

  const AppointmentWithPatient({required this.appointment, required this.patient});

  @override
  List<Object> get props => [appointment, patient];
}
