import 'package:psitech_peru/data/local/app_database.dart';

// Contrato para el repositorio de Tests usando Drift
abstract class TestRepository {
  Future<TestResult?> getTestResultById(int testId);
  Future<void> addTestResult(TestResultsCompanion testResult);
  Future<bool> updateTestResult(TestResultsCompanion testResult);
  Future<void> deleteTestResult(int testId);
  Future<List<TestResult>> searchTests(String query);
}
