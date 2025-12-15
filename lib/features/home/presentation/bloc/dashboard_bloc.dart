import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:equatable/equatable.dart';

import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/domain/repositories/patient_repository.dart';
import 'package:psitech_peru/domain/repositories/appointment_repository.dart';
import 'package:psitech_peru/domain/repositories/user_repository.dart'; // <-- IMPORT CRÍTICO

part 'dashboard_event.dart';
part 'dashboard_state.dart';

@injectable
class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final PatientRepository _patientRepository;
  final AppointmentRepository _appointmentRepository;
  final UserRepository _userRepository;

  DashboardBloc(
    this._patientRepository,
    this._appointmentRepository,
    this._userRepository,
  ) : super(DashboardInitial()) {
    on<LoadDashboardData>((event, emit) async {
      emit(DashboardLoading());
      try {
        // Cargar todos los datos en paralelo
        final results = await Future.wait([
          _userRepository.getFirstUser(),
          _patientRepository.getActivePatientCount(),
          _appointmentRepository.getTodaysAppointmentCount(),
        ]);

        // Castear los resultados a sus tipos correctos
        final user = results[0] as User?;
        final activePatients = results[1] as int;
        final todaysAppointments = results[2] as int;

        emit(DashboardLoaded(
          user: user, // Pasar el objeto User completo
          activePatients: activePatients,
          todaysAppointments: todaysAppointments,
        ));
      } catch (e) {
        emit(DashboardError("Error al cargar el dashboard: ${e.toString()}"));
      }
    });
  }
}
