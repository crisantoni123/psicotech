import 'package:psitech_peru/data/patient.dart';
import 'package:psitech_peru/data/test_result.dart';

// Contrato para el repositorio de pacientes usando Hive
abstract class PatientRepository {
  Future<List<Patient>> getAllPatients({String query, String statusFilter});
  Future<Patient?> getPatient(String dni);
  Future<void> savePatient(Patient patient);
  Future<void> deletePatient(String dni);
  Future<List<TestResult>> getTestsForPatient(String patientDni);
  Future<void> addTestForPatient(String patientDni, TestResult test);
}
