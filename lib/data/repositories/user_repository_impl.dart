import 'package:injectable/injectable.dart';
import 'package:drift/drift.dart';
import '../../domain/repositories/user_repository.dart';
import '../local/app_database.dart';

@Injectable(as: UserRepository)
class UserRepositoryImpl implements UserRepository {
  final AppDatabase _appDatabase;

  UserRepositoryImpl(this._appDatabase);

  @override
  Future<User?> getFirstUser() {
    return (_appDatabase.select(_appDatabase.users)).getSingleOrNull();
  }

  @override
  Future<void> saveUser(UsersCompanion user) {
    // Esto insertará el usuario si no existe, o lo actualizará si ya existe (basado en la clave primaria)
    return _appDatabase.into(_appDatabase.users).insertOnConflictUpdate(user);
  }
}
