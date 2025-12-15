import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:psitech_peru/data/appointment.dart';
import 'package:psitech_peru/domain/repositories/appointment_repository.dart';

@Injectable(as: AppointmentRepository)
class AppointmentRepositoryImpl implements AppointmentRepository {
  late final Box<Appointment> _appointmentBox;

  AppointmentRepositoryImpl() {
    _appointmentBox = Hive.box<Appointment>('appointments');
  }

  @override
  Future<List<Appointment>> getAllAppointments() async {
    return _appointmentBox.values.toList();
  }

  @override
  Future<void> saveAppointment(Appointment appointment) async {
    await _appointmentBox.add(appointment);
  }

  @override
  Future<void> deleteAppointment(dynamic key) async {
    await _appointmentBox.delete(key);
  }
}
