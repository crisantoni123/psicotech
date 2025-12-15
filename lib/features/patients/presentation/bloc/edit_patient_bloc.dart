import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:drift/drift.dart';
import 'package:equatable/equatable.dart';

import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/domain/repositories/patient_repository.dart';

part 'edit_patient_event.dart';
part 'edit_patient_state.dart';

@injectable
class EditPatientBloc extends Bloc<EditPatientEvent, EditPatientState> {
  final PatientRepository _patientRepository;

  EditPatientBloc(this._patientRepository) : super(EditPatientInitial()) {
    on<UpdatePatient>((event, emit) async {
      emit(EditPatientLoading());
      try {
        await _patientRepository.updatePatient(event.patient);
        emit(EditPatientSuccess());
      } catch (e) {
        emit(EditPatientError("Error al actualizar el paciente: ${e.toString()}"));
      }
    });
  }
}
