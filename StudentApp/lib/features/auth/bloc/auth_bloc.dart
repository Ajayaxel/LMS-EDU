// ignore_for_file: avoid_print
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:studentapp/features/auth/data/auth_repository.dart';
import 'package:studentapp/features/auth/data/models/auth_models.dart';
import 'package:studentapp/features/auth/bloc/auth_event.dart';
import 'package:studentapp/features/auth/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;

  AuthBloc({required AuthRepository authRepository})
      : _authRepository = authRepository,
        super(AuthInitial()) {
    on<AuthCheckRequested>(_onCheckRequested);
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthRegisterRequested>(_onRegisterRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      final token = await _authRepository.getToken();
      if (token != null && token.isNotEmpty) {
        emit(AuthAuthenticated(token));
      } else {
        emit(AuthUnauthenticated());
      }
    } catch (_) {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final request = LoginRequest(
        email: event.email,
        password: event.password,
      );
      final response = await _authRepository.login(request);
      
      // Persist token locally upon successful login
      await _authRepository.persistToken(response.accessToken);
      
      emit(AuthAuthenticated(response.accessToken, isSignup: false));
    } on AuthException catch (error) {
      print('AuthBloc: Caught AuthException: message="${error.message}", statusCode=${error.statusCode}');
      emit(AuthFailure(error.message));
    } catch (error) {
      print('AuthBloc: Caught generic error: $error');
      emit(AuthFailure(error.toString()));
    }
  }

  Future<void> _onRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final request = RegisterRequest(
        name: event.name,
        email: event.email,
        phone: event.phone,
        password: event.password,
        program: event.program,
      );
      final response = await _authRepository.register(request);
      
      // Persist token locally upon successful registration
      await _authRepository.persistToken(response.accessToken);
      
      emit(AuthAuthenticated(response.accessToken, isSignup: true));
    } on AuthException catch (error) {
      print('AuthBloc: Caught AuthException: message="${error.message}", statusCode=${error.statusCode}');
      emit(AuthFailure(error.message));
    } catch (error) {
      print('AuthBloc: Caught generic error: $error');
      emit(AuthFailure(error.toString()));
    }
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      // Delete token from local storage
      await _authRepository.deleteToken();
    } catch (_) {}
    emit(AuthUnauthenticated());
  }
}
