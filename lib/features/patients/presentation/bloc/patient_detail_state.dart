part of 'patient_detail_bloc.dart';

@immutable
abstract class PatientDetailState extends Equatable {
  const PatientDetailState();

  @override
  List<Object> get props => [];
}

class PatientDetailInitial extends PatientDetailState {}

class PatientDetailLoading extends PatientDetailState {}

class PatientDetailLoaded extends PatientDetailState {
  final Patient patient;
  final List<TestResult> tests;
  const PatientDetailLoaded({required this.patient, required this.tests});

  @override
  List<Object> get props => [patient, tests];
}

class PatientDetailReportGenerated extends PatientDetailState {
  final Uint8List pdfData;
  const PatientDetailReportGenerated(this.pdfData);

  @override
  List<Object> get props => [pdfData];
}

class PatientDetailDeleted extends PatientDetailState {}

class PatientDetailError extends PatientDetailState {
  final String message;
  const PatientDetailError(this.message);

  @override
  List<Object> get props => [message];
}
