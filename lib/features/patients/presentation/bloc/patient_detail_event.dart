part of 'patient_detail_bloc.dart';

abstract class PatientDetailEvent extends Equatable {
  const PatientDetailEvent();

  @override
  List<Object> get props => [];
}

class LoadPatientDetail extends PatientDetailEvent {
  final int patientId;
  const LoadPatientDetail(this.patientId);
}

class GeneratePatientReport extends PatientDetailEvent {}

class DeletePatient extends PatientDetailEvent {
  final int patientId;
  const DeletePatient(this.patientId);
}
