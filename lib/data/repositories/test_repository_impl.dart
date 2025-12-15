import 'package:injectable/injectable.dart';
import 'package:drift/drift.dart';
import 'package:psitech_peru/domain/repositories/test_repository.dart';
import 'package:psitech_peru/data/local/app_database.dart';

@Singleton(as: TestRepository) // <-- ANOTACIÓN CORREGIDA
class TestRepositoryImpl implements TestRepository {
  final AppDatabase _appDatabase;

  TestRepositoryImpl(this._appDatabase);

  @override
  Future<void> addTestResult(TestResultsCompanion testResult) {
    return _appDatabase.into(_appDatabase.testResults).insert(testResult);
  }

  @override
  Future<TestResult?> getTestResultById(int testId) {
    return (_appDatabase.select(_appDatabase.testResults)..where((t) => t.id.equals(testId))).getSingleOrNull();
  }

  @override
  Future<void> deleteTestResult(int testId) {
    return (_appDatabase.delete(_appDatabase.testResults)..where((t) => t.id.equals(testId))).go();
  }

  @override
  Future<bool> updateTestResult(TestResultsCompanion testResult) {
    return _appDatabase.update(_appDatabase.testResults).replace(testResult);
  }

  @override
  Future<List<TestResult>> searchTests(String query) {
    final select = _appDatabase.select(_appDatabase.testResults);
    if (query.isNotEmpty) {
      select.where((t) => t.testName.like('%$query%'));
    }
    return select.get();
  }
}
