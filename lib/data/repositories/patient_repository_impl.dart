import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:psitech_peru/data/patient.dart';
import 'package:psitech_peru/data/test_result.dart';
import 'package:psitech_peru/domain/repositories/patient_repository.dart';

@Injectable(as: PatientRepository) // <-- Cambiado a Injectable simple
class PatientRepositoryImpl implements PatientRepository {
  final Box<Patient> _patientsBox;
  final Box<TestResult> _testsBox;

  PatientRepositoryImpl() 
      : _patientsBox = Hive.box<Patient>('patientsBox'),
        _testsBox = Hive.box<TestResult>('testsBox');

  @override
  Future<List<Patient>> getAllPatients({String query = '', String statusFilter = 'Todos'}) async {
    var patients = _patientsBox.values;
    if (query.isNotEmpty) {
      patients = patients.where((p) =>
              p.firstName.toLowerCase().contains(query.toLowerCase()) ||
              p.lastName.toLowerCase().contains(query.toLowerCase()) ||
              p.dni.contains(query));
    }
    if (statusFilter == 'Activos') {
      patients = patients.where((p) => p.isActive);
    } else if (statusFilter == 'Inactivos') {
      patients = patients.where((p) => !p.isActive);
    }
    return patients.toList();
  }

  @override
  Future<Patient?> getPatient(String dni) async {
    return _patientsBox.get(dni);
  }

  @override
  Future<void> savePatient(Patient patient) async {
    return _patientsBox.put(patient.dni, patient);
  }

  @override
  Future<void> deletePatient(String dni) async {
    final patient = await getPatient(dni);
    if (patient != null) {
      for (var key in patient.testKeys) {
        await _testsBox.delete(key);
      }
    }
    return _patientsBox.delete(dni);
  }

  @override
  Future<List<TestResult>> getTestsForPatient(String patientDni) async {
    final patient = await getPatient(patientDni);
    if (patient == null) return [];
    return patient.testKeys.map((key) => _testsBox.get(key)).whereType<TestResult>().toList();
  }

  @override
  Future<void> addTestForPatient(String patientDni, TestResult test) async {
    final patient = await getPatient(patientDni);
    if (patient != null) {
      final testKey = await _testsBox.add(test);
      final updatedPatient = Patient(
        firstName: patient.firstName,
        lastName: patient.lastName,
        dni: patient.dni,
        birthDate: patient.birthDate,
        notes: patient.notes,
        isActive: patient.isActive,
        testKeys: List.from(patient.testKeys)..add(testKey),
      );
      await savePatient(updatedPatient);
    }
  }
}
