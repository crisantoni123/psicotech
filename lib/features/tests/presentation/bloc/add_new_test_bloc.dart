import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:drift/drift.dart';
import 'package:equatable/equatable.dart';

import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/domain/repositories/test_repository.dart';

part 'add_new_test_event.dart';
part 'add_new_test_state.dart';

@injectable
class AddNewTestBloc extends Bloc<AddNewTestEvent, AddNewTestState> {
  final TestRepository _testRepository;

  AddNewTestBloc(this._testRepository) : super(AddNewTestInitial()) {
    on<SaveNewTestResult>((event, emit) async {
      emit(AddNewTestLoading());
      try {
        final newTestResult = TestResultsCompanion(
          patientId: Value(event.patientId),
          testName: Value(event.testName),
          score: Value(event.score),
          diagnosis: Value(event.diagnosis),
          testDate: Value(event.testDate),
        );
        await _testRepository.addTestResult(newTestResult);
        emit(AddNewTestSuccess());
      } catch (e) {
        emit(AddNewTestError("Error al guardar el test: ${e.toString()}"));
      }
    });
  }
}
