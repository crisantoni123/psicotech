import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:drift/drift.dart'; // <-- IMPORT CRÍTICO para Value()
import 'package:equatable/equatable.dart';

import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/domain/repositories/appointment_repository.dart';
import 'package:psitech_peru/domain/repositories/patient_repository.dart';

part 'add_new_appointment_event.dart';
part 'add_new_appointment_state.dart';

@injectable
class AddNewAppointmentBloc extends Bloc<AddNewAppointmentEvent, AddNewAppointmentState> {
  final AppointmentRepository _appointmentRepository;
  final PatientRepository _patientRepository;

  AddNewAppointmentBloc(this._appointmentRepository, this._patientRepository) : super(AddNewAppointmentInitial()) {
    on<LoadInitialData>((event, emit) async {
      try {
        final patients = await _patientRepository.getAllPatients(statusFilter: 'Activos');
        emit(AddNewAppointmentFormReady(patients));
      } catch (e) {
        emit(const AddNewAppointmentError('No se pudo cargar la lista de pacientes.'));
      }
    });

    on<SaveNewAppointment>((event, emit) async {
      emit(AddNewAppointmentLoading());
      try {
        // Creación correcta del Companion para Drift
        final newAppointment = AppointmentsCompanion(
          patientId: Value(event.patientId),
          appointmentDate: Value(event.date),
          notes: Value(event.notes),
        );

        await _appointmentRepository.addAppointment(newAppointment);

        emit(AddNewAppointmentSuccess());
      } catch (e) {
        emit(const AddNewAppointmentError('No se pudo guardar la cita. Intente de nuevo.'));
      }
    });
  }
}
