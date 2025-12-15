import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:equatable/equatable.dart';

import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/domain/entities/ordering_mode.dart';
import 'package:psitech_peru/domain/repositories/patient_repository.dart';

part 'patient_list_event.dart';
part 'patient_list_state.dart';

@injectable
class PatientListBloc extends Bloc<PatientListEvent, PatientListState> {
  final PatientRepository _patientRepository;

  PatientListBloc(this._patientRepository) : super(PatientListInitial()) {
    on<LoadPatientList>((event, emit) async {
      emit(PatientListLoading());
      try {
        final patients = await _patientRepository.getAllPatients(
          query: event.query,
          statusFilter: event.statusFilter,
          sortBy: event.sortBy,
        );
        emit(PatientListLoaded(patients));
      } catch (e) {
        emit(PatientListError(e.toString()));
      }
    });
  }
}
