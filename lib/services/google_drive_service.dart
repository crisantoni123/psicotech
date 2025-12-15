import 'dart:io';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/drive/v3.dart' as drive;
import 'package:extension_google_sign_in_as_googleapis_auth/extension_google_sign_in_as_googleapis_auth.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:psitech_peru/core/error/exceptions.dart';

@lazySingleton
class GoogleDriveService {
  final GoogleSignIn _googleSignIn;
  static const _dbFileName = 'db.sqlite'; // El nombre de la base de datos de Drift

  GoogleDriveService(this._googleSignIn);

  Future<drive.DriveApi?> _getDriveApi() async {
    try {
      final user = await _googleSignIn.signInSilently() ?? await _googleSignIn.signIn();
      if (user == null) {
        throw GeneralException(message: 'No se pudo iniciar sesión con Google.');
      }
      final httpClient = await user.authenticatedClient();
      if (httpClient == null) {
        throw GeneralException(message: 'No se pudo obtener el cliente autenticado de Google.');
      }
      return drive.DriveApi(httpClient);
    } catch (e) {
      print('Error getting Drive API: $e');
      throw NetworkException(message: 'Error de autenticación con Google.');
    }
  }

  Future<String?> _findFileId(drive.DriveApi driveApi) async {
    try {
      final fileList = await driveApi.files.list(
        spaces: 'appDataFolder',
        $fields: 'files(id, name)',
      );
      final files = fileList.files;
      if (files == null) return null;

      final foundFile = files.firstWhere((file) => file.name == _dbFileName, orElse: () => drive.File(id: null));
      return foundFile.id;
    } catch (e) {
      return null;
    }
  }

  Future<void> uploadBackup() async {
    final driveApi = await _getDriveApi();
    if (driveApi == null) return;

    final dbFolder = await getApplicationDocumentsDirectory();
    final dbFile = File(p.join(dbFolder.path, _dbFileName));

    if (!await dbFile.exists()) {
      throw CacheException(message: 'El archivo de la base de datos (db.sqlite) no existe.');
    }

    try {
      final driveFile = drive.File()..name = _dbFileName;
      final fileId = await _findFileId(driveApi);

      if (fileId == null) {
        driveFile.parents = ['appDataFolder'];
        await driveApi.files.create(driveFile, uploadMedia: drive.Media(dbFile.openRead(), await dbFile.length()));
      } else {
        await driveApi.files.update(driveFile, fileId, uploadMedia: drive.Media(dbFile.openRead(), await dbFile.length()));
      }
    } catch (e) {
      throw ServerException(message: 'Error al subir la copia de seguridad a Google Drive.');
    }
  }

  Future<void> downloadBackupAndRestore() async {
    final driveApi = await _getDriveApi();
    if (driveApi == null) return;

    try {
      final fileId = await _findFileId(driveApi);
      if (fileId == null) {
        throw GeneralException(message: 'No se encontró ninguna copia de seguridad en Google Drive.');
      }

      final drive.Media media = await driveApi.files.get(fileId, downloadOptions: drive.DownloadOptions.fullMedia) as drive.Media;

      final dbFolder = await getApplicationDocumentsDirectory();
      final dbFile = File(p.join(dbFolder.path, _dbFileName));

      final List<int> dataStore = [];
      await media.stream.forEach((data) {
        dataStore.addAll(data);
      });

      await dbFile.writeAsBytes(dataStore);

    } catch (e) {
      throw ServerException(message: 'Error al descargar la copia de seguridad desde Google Drive.');
    }
  }
}
