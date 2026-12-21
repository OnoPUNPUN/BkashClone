import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/use_cases/register_user.dart';
import '../../domain/use_cases/verify_user_pin.dart';
import 'auth_events.dart';
import 'auth_state.dart';

final class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._registerUser, this._verifyUserPin)
    : super(const AuthInitial()) {
    on<RegisterRequested>(_onRegisterRequested);
    on<LoginRequested>(_onLoginRequested);
  }

  final RegisterUser _registerUser;
  final VerifyUserPin _verifyUserPin;

  Future<void> _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthRegistrationInProgress());
    try {
      final user = await _registerUser(
        name: event.name,
        phone: event.phone,
        pin: event.pin,
      );
      emit(AuthRegistrationSuccess(user.phone));
    } catch (error) {
      emit(AuthRegistrationFailure(error.toString()));
    }
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoginInProgress());
    try {
      final isValid = await _verifyUserPin(event.pin);
      if (isValid) {
        emit(const AuthLoginSuccess());
      } else {
        emit(const AuthLoginFailure('Incorrect bKash PIN. Please try again.'));
      }
    } catch (error) {
      emit(AuthLoginFailure(error.toString()));
    }
  }
}
