import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:stream_transform/stream_transform.dart';
import 'package:equatable/equatable.dart';

import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/domain/repositories/patient_repository.dart';
import 'package:psitech_peru/domain/repositories/test_repository.dart';

part 'search_event.dart';
part 'search_state.dart';

EventTransformer<E> debounce<E>(Duration duration) {
  return (events, mapper) => events.debounce(duration).switchMap(mapper);
}

@injectable
class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final PatientRepository _patientRepository;
  final TestRepository _testRepository;

  SearchBloc(this._patientRepository, this._testRepository) : super(SearchInitial()) {
    on<SearchQueryChanged>(
      (event, emit) async {
        if (event.query.isEmpty) {
          return emit(SearchInitial());
        }

        emit(SearchLoading());

        try {
          final results = await Future.wait([
            _patientRepository.getAllPatients(query: event.query),
            _testRepository.searchTests(event.query),
          ]);

          final patients = results[0] as List<Patient>;
          final tests = results[1] as List<TestResult>;

          emit(SearchLoaded(patients: patients, tests: tests));
        } catch (e) {
          emit(SearchError('Ocurrió un error durante la búsqueda.'));
        }
      },
      transformer: debounce(const Duration(milliseconds: 300)),
    );
  }
}
