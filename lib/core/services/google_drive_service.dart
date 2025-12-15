import 'dart:convert';
import 'dart:io';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/drive/v3.dart' as drive;
import 'package:extension_google_sign_in_as_googleapis_auth/extension_google_sign_in_as_googleapis_auth.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:injectable/injectable.dart';
import 'package:psitech_peru/data/patient.dart';
import 'package:psitech_peru/data/appointment.dart';
import 'package:psitech_peru/data/test_result.dart';
import 'package:psitech_peru/core/error/exceptions.dart';

@lazySingleton
class GoogleDriveService {
  final GoogleSignIn _googleSignIn;
  static const _fileName = 'psitech_backup.json';

  GoogleDriveService(this._googleSignIn);

  Future<drive.DriveApi?> _getDriveApi() async {
    final user = await _googleSignIn.signInSilently() ?? await _googleSignIn.signIn();
    if (user == null) throw GeneralException(message: 'No se pudo iniciar sesión con Google.');
    final httpClient = await user.authenticatedClient();
    if (httpClient == null) throw GeneralException(message: 'No se pudo obtener el cliente autenticado.');
    return drive.DriveApi(httpClient);
  }

  Future<void> uploadBackup() async {
    final driveApi = await _getDriveApi();
    if (driveApi == null) return;

    final backupData = {
      'patients': Hive.box<Patient>('patients').values.map((p) => p.toJson()).toList(),
      'tests': Hive.box<TestResult>('tests').values.map((t) => t.toJson()).toList(),
      'appointments': Hive.box<Appointment>('appointments').values.map((a) => a.toJson()).toList(),
    };

    final jsonString = jsonEncode(backupData);
    final tempDir = await getTemporaryDirectory();
    final file = File('${tempDir.path}/$_fileName');
    await file.writeAsString(jsonString);

    final driveFile = drive.File()..name = _fileName;
    final media = drive.Media(file.openRead(), await file.length());

    final fileList = await driveApi.files.list(spaces: 'appDataFolder', $fields: 'files(id, name)');
    final existingFile = fileList.files?.firstWhere((f) => f.name == _fileName, orElse: () => drive.File());

    if (existingFile?.id == null) {
      driveFile.parents = ['appDataFolder'];
      await driveApi.files.create(driveFile, uploadMedia: media);
    } else {
      await driveApi.files.update(driveFile, existingFile!.id!, uploadMedia: media);
    }
  }

  Future<void> downloadBackupAndRestore() async {
    final driveApi = await _getDriveApi();
    if (driveApi == null) return;

    final fileList = await driveApi.files.list(spaces: 'appDataFolder', $fields: 'files(id, name)');
    final backupFile = fileList.files?.firstWhere((f) => f.name == _fileName, orElse: () => drive.File());

    if (backupFile?.id == null) {
      throw GeneralException(message: 'No se encontró ninguna copia de seguridad.');
    }

    final drive.Media media = await driveApi.files.get(backupFile!.id!, downloadOptions: drive.DownloadOptions.fullMedia) as drive.Media;
    
    final fileContents = await utf8.decodeStream(media.stream);
    final backupData = jsonDecode(fileContents) as Map<String, dynamic>;

    await Hive.box<Patient>('patients').clear();
    await Hive.box<TestResult>('tests').clear();
    await Hive.box<Appointment>('appointments').clear();

    final patients = (backupData['patients'] as List).map((p) => Patient.fromJson(p));
    for (var patient in patients) {
      Hive.box<Patient>('patients').put(patient.dni, patient);
    }
    final tests = (backupData['tests'] as List).map((t) => TestResult.fromJson(t));
    for (var test in tests) {
       Hive.box<TestResult>('tests').add(test);
    }
    final appointments = (backupData['appointments'] as List).map((a) => Appointment.fromJson(a));
    for (var appointment in appointments) {
       Hive.box<Appointment>('appointments').add(appointment);
    }
  }
}
