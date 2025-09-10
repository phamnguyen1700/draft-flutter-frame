import '../../domain/entities/auth_result.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<AuthResult> login(String email, String password) async {
    try {
      final userModel = await remoteDataSource.login(email, password);
      await localDataSource.saveUser(userModel);
      await localDataSource.setLoggedIn(true);
      return AuthResult.success(userModel);
    } catch (e) {
      return AuthResult.failure('Login failed: ${e.toString()}');
    }
  }

  @override
  Future<AuthResult> register(String email, String password) async {
    try {
      final userModel = await remoteDataSource.register(email, password);
      await localDataSource.saveUser(userModel);
      await localDataSource.setLoggedIn(true);
      return AuthResult.success(userModel);
    } catch (e) {
      return AuthResult.failure('Registration failed: ${e.toString()}');
    }
  }

  @override
  Future<AuthResult> logout() async {
    try {
      await remoteDataSource.logout();
      await localDataSource.clearUser();
      return AuthResult.success(
        User(
          id: '',
          email: '',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      );
    } catch (e) {
      // Even if remote logout fails, clear local data
      await localDataSource.clearUser();
      return AuthResult.failure('Logout failed: ${e.toString()}');
    }
  }

  @override
  Future<User?> getCurrentUser() async {
    try {
      final userModel = await localDataSource.getCachedUser();
      return userModel;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    return await localDataSource.isLoggedIn();
  }

  @override
  Stream<User?> get authStateChanges async* {
    // This is a simplified implementation
    // In a real app, you might want to use Firebase Auth or similar
    // which provides real-time auth state changes
    yield await getCurrentUser();
  }
}
