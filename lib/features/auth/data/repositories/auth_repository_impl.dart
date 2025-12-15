import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/domain/repositories/user_repository.dart';
import '../../domain/repositories/auth_repository.dart';
import 'package:drift/drift.dart';

@Singleton(as: AuthRepository) // <-- ANOTACIÓN CORREGIDA
class AuthRepositoryImpl implements AuthRepository {
  final GoogleSignIn _googleSignIn;
  final UserRepository _userRepository;

  AuthRepositoryImpl(this._googleSignIn, this._userRepository);

  @override
  Future<User?> signIn() async {
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return null;
      }

      final userCompanion = UsersCompanion(
        email: Value(googleUser.email),
        fullName: Value(googleUser.displayName ?? 'Usuario'),
      );
      
      await _userRepository.saveUser(userCompanion);
      return await _userRepository.getFirstUser();

    } catch (e) {
      print('Error during sign in: $e');
      return null;
    }
  }

  @override
  Future<void> signOut() async {
    await _googleSignIn.signOut();
  }

  @override
  Future<User?> getCurrentUser() async {
    try {
        final googleUser = await _googleSignIn.signInSilently();
        if (googleUser == null) return null;
        return await _userRepository.getFirstUser();
    } catch (e) {
        return null;
    }
  }
}
