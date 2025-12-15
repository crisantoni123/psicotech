import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/drive/v3.dart' as drive;
import 'injection_container.config.dart';

// NO MÁS import de app_database.dart aquí, ya que no es necesario

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: r'$initGetIt', 
  preferRelativeImports: true, 
  asExtension: false, 
)
Future<void> configureDependencies() async => $initGetIt(getIt);

// Módulo de inyección principal y ÚNICO
@module
abstract class AppModule {

  // Le dice a Injectable cómo construir GoogleSignIn
  // Es un singleton perezoso, solo se crea cuando se necesita por primera vez.
  @lazySingleton
  GoogleSignIn get googleSignIn => GoogleSignIn(
    scopes: [
      drive.DriveApi.driveFileScope,
      drive.DriveApi.driveAppdataScope
    ],
  );
  
  // NOTA: No registramos AppDatabase aquí porque los repositorios
  // la construirán ellos mismos o la recibirán de otro modo.
  // Mantener esto simple resuelve el problema principal.
}
