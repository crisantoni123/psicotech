import 'dart:typed_data';
import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:equatable/equatable.dart';

import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/domain/repositories/patient_repository.dart';
import 'package:psitech_peru/domain/repositories/appointment_repository.dart';
import 'package:psitech_peru/core/services/pdf_service.dart';

part 'reports_event.dart';
part 'reports_state.dart';

@injectable
class ReportsBloc extends Bloc<ReportsEvent, ReportsState> {
  final PatientRepository _patientRepository;
  final AppointmentRepository _appointmentRepository;
  final PdfService _pdfService;

  ReportsBloc(this._patientRepository, this._appointmentRepository, this._pdfService) : super(ReportsInitial()) {
    on<LoadReportsData>((event, emit) async {
      emit(ReportsLoading());
      try {
        final results = await Future.wait([
          _patientRepository.getActivePatientCount(),
          _appointmentRepository.getCompletedSessionsCount(),
          _appointmentRepository.getSessionTrends(),
          _patientRepository.getRecentPatients(),
        ]);

        emit(ReportsLoaded(
          activePatients: results[0] as int,
          recentSessions: results[1] as int,
          sessionTrends: results[2] as Map<String, int>,
          recentPatients: results[3] as List<Patient>,
        ));
      } catch (e) {
        emit(ReportsError("Error al cargar los datos de informes: ${e.toString()}"));
      }
    });

    on<GeneratePdfReport>((event, emit) async {
      if (state is ReportsLoaded) {
        final loadedState = state as ReportsLoaded;
        try {
          final pdfData = await _pdfService.generateReport(
            activePatients: loadedState.activePatients,
            recentSessions: loadedState.recentSessions,
            sessionTrends: loadedState.sessionTrends,
            recentPatients: loadedState.recentPatients,
          );
          emit(ReportsPdfGenerated(pdfData));
        } catch (e) {
          emit(ReportsError("Error al generar el PDF: ${e.toString()}"));
        }
      }
    });
  }
}
