import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/use_cases/register_user.dart';
import 'auth_events.dart';
import 'auth_state.dart';

final class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._registerUser) : super(const AuthInitial()) {
    on<RegisterRequested>(_onRegisterRequested);
  }

  final RegisterUser _registerUser;

  Future<void> _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthRegistrationInProgress());
    try {
      final user = await _registerUser(name: event.name, phone: event.phone);
      emit(AuthRegistrationSuccess(user.phone));
    } catch (error) {
      emit(AuthRegistrationFailure(error.toString()));
    }
  }
}
