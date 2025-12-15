part of 'edit_patient_bloc.dart';

@immutable
abstract class EditPatientEvent extends Equatable {
  const EditPatientEvent();

  @override
  List<Object> get props => [];
}

class UpdatePatient extends EditPatientEvent {
  final PatientsCompanion patient;
  const UpdatePatient(this.patient);
}
