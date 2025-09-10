import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final LogoutUseCase logoutUseCase;

  AuthBloc({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.logoutUseCase,
  }) : super(const AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<RegisterRequested>(_onRegisterRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<AuthStatusChecked>(_onAuthStatusChecked);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    final result = await loginUseCase(event.email, event.password);

    if (result.isSuccess && result.user != null) {
      emit(AuthAuthenticated(user: result.user!));
      // Navigation sẽ được xử lý trong UI layer
    } else {
      emit(AuthError(message: result.errorMessage ?? 'Login failed'));
    }
  }

  Future<void> _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    final result = await registerUseCase(
      event.email,
      event.password,
      event.confirmPassword,
    );

    if (result.isSuccess && result.user != null) {
      emit(AuthAuthenticated(user: result.user!));
      // Navigation sẽ được xử lý trong UI layer
    } else {
      emit(AuthError(message: result.errorMessage ?? 'Registration failed'));
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    final result = await logoutUseCase();

    if (result.isSuccess) {
      emit(const AuthUnauthenticated());
    } else {
      emit(AuthError(message: result.errorMessage ?? 'Logout failed'));
    }
  }

  Future<void> _onAuthStatusChecked(
    AuthStatusChecked event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    // Check if user is logged in
    // This would typically check local storage or make an API call
    emit(const AuthUnauthenticated());
  }
}
