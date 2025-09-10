import '../entities/auth_result.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<AuthResult> login(String email, String password);
  Future<AuthResult> register(String email, String password);
  Future<AuthResult> logout();
  Future<User?> getCurrentUser();
  Future<bool> isLoggedIn();
  Stream<User?> get authStateChanges;
}
