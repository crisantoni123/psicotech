import '../../data/local/app_database.dart';

// Contrato para el repositorio de Usuario usando Drift
abstract class UserRepository {
  Future<User?> getFirstUser();
  Future<void> saveUser(UsersCompanion user);
}
