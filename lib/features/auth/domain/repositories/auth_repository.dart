import 'package:psitech_peru/data/local/app_database.dart';

abstract class AuthRepository {
  Future<User?> signIn();
  Future<void> signOut();
  Future<User?> getCurrentUser();
}
