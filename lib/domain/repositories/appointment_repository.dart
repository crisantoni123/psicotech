import 'package:psitech_peru/data/appointment.dart';

abstract class AppointmentRepository {
  Future<List<Appointment>> getAllAppointments();
  Future<void> saveAppointment(Appointment appointment);
  Future<void> deleteAppointment(dynamic key);
}
