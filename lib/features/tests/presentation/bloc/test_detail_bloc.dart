import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import '../../../../domain/repositories/test_repository.dart';
import '../../../../data/local/app_database.dart';

part 'test_detail_event.dart';
part 'test_detail_state.dart';

@injectable
class TestDetailBloc extends Bloc<TestDetailEvent, TestDetailState> {
  final TestRepository _testRepository;

  TestDetailBloc(this._testRepository) : super(TestDetailInitial()) {
    on<LoadTestDetail>((event, emit) async {
      emit(TestDetailLoading());
      try {
        final testResult = await _testRepository.getTestResultById(event.testId);
        if (testResult != null) {
          emit(TestDetailLoaded(testResult));
        } else {
          emit(TestDetailError('No se encontró el resultado del test.'));
        }
      } catch (e) {
        emit(TestDetailError(e.toString()));
      }
    });

    on<DeleteTest>((event, emit) async {
      emit(TestDetailLoading());
      try {
        await _testRepository.deleteTestResult(event.testId);
        emit(TestDetailDeletionSuccess());
      } catch (e) {
        emit(TestDetailError(e.toString()));
      }
    });
  }
}
