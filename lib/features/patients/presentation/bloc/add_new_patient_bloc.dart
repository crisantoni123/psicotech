import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import 'package:psitech_peru/data/patient.dart'; // <-- Modelo Hive
import 'package:psitech_peru/domain/repositories/patient_repository.dart';

part 'add_new_patient_event.dart';
part 'add_new_patient_state.dart';

@injectable
class AddNewPatientBloc extends Bloc<AddNewPatientEvent, AddNewPatientState> {
  final PatientRepository _patientRepository;

  AddNewPatientBloc(this._patientRepository) : super(AddNewPatientInitial()) {
    on<SaveNewPatient>((event, emit) async {
      emit(AddNewPatientLoading());
      try {
        // Lógica HIVE: Crear un objeto Patient directamente
        final newPatient = Patient(
          firstName: event.firstName,
          lastName: event.lastName,
          dni: event.dni,
          birthDate: event.birthDate,
          // ... otros campos con valores por defecto
        );
        await _patientRepository.savePatient(newPatient);
        emit(AddNewPatientSuccess());
      } catch (e) {
        emit(AddNewPatientError("Error al guardar el paciente: ${e.toString()}"));
      }
    });
  }
}
