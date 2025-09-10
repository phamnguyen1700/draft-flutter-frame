import '../entities/auth_result.dart';
import '../repositories/auth_repository.dart';

class LogoutUseCase {
  final AuthRepository _authRepository;

  LogoutUseCase(this._authRepository);

  Future<AuthResult> call() async {
    return await _authRepository.logout();
  }
}
