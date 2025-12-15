import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:drift/drift.dart';
import 'package:equatable/equatable.dart';

import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/domain/repositories/test_repository.dart';

part 'edit_test_event.dart';
part 'edit_test_state.dart';

@injectable
class EditTestBloc extends Bloc<EditTestEvent, EditTestState> {
  final TestRepository _testRepository;

  EditTestBloc(this._testRepository) : super(EditTestInitial()) {
    on<UpdateTest>((event, emit) async {
      emit(EditTestLoading());
      try {
        // Se crea un Companion para la actualización
        final testResultCompanion = TestResultsCompanion(
          id: Value(event.testId),
          testName: Value(event.testName),
          score: Value(event.score),
          diagnosis: Value(event.diagnosis),
          testDate: Value(event.testDate),
        );

        // Se llama al método correcto del repositorio Drift
        await _testRepository.updateTestResult(testResultCompanion);
        emit(EditTestSuccess());
      } catch (e) {
        emit(EditTestError("Error al actualizar el test: ${e.toString()}"));
      }
    });
  }
}
