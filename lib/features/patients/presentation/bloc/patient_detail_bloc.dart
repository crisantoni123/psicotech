import 'dart:typed_data';
import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import 'package:psitech_peru/core/services/pdf_service.dart';
import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/domain/repositories/patient_repository.dart';

part 'patient_detail_event.dart';
part 'patient_detail_state.dart';

@injectable
class PatientDetailBloc extends Bloc<PatientDetailEvent, PatientDetailState> {
  final PatientRepository _patientRepository;
  final PdfService _pdfService;
  Patient? _currentPatient;
  List<TestResult> _currentTests = [];

  PatientDetailBloc(this._patientRepository, this._pdfService) : super(PatientDetailInitial()) {
    on<LoadPatientDetail>((event, emit) async {
      emit(PatientDetailLoading());
      try {
        final patient = await _patientRepository.getPatientById(event.patientId);
        if (patient != null) {
          _currentPatient = patient;
          _currentTests = await _patientRepository.getTestsForPatient(event.patientId);
          emit(PatientDetailLoaded(patient: patient, tests: _currentTests));
        } else {
          emit(const PatientDetailError('No se encontró al paciente.'));
        }
      } catch (e) {
        emit(PatientDetailError(e.toString()));
      }
    });

    on<GeneratePatientReport>((event, emit) async {
      if (_currentPatient != null) {
        try {
          final pdfData = await _pdfService.generatePatientReport(_currentPatient!, _currentTests);
          emit(PatientDetailReportGenerated(pdfData));
          emit(PatientDetailLoaded(patient: _currentPatient!, tests: _currentTests)); 
        } catch (e) {
          emit(const PatientDetailError('No se pudo generar el informe PDF.'));
        }
      }
    });

    on<DeletePatient>((event, emit) async {
      try {
        await _patientRepository.deactivatePatient(event.patientId);
        emit(PatientDetailDeleted());
      } catch (e) {
        emit(const PatientDetailError('No se pudo desactivar el paciente.'));
      }
    });
  }
}
