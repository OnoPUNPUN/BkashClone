import 'package:equatable/equatable.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

final class AuthInitial extends AuthState {
  const AuthInitial();
}

final class AuthRegistrationInProgress extends AuthState {
  const AuthRegistrationInProgress();
}

final class AuthRegistrationSuccess extends AuthState {
  const AuthRegistrationSuccess(this.phone);

  final String phone;

  @override
  List<Object?> get props => [phone];
}

final class AuthRegistrationFailure extends AuthState {
  const AuthRegistrationFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class AuthLoginInProgress extends AuthState {
  const AuthLoginInProgress();
}

final class AuthLoginSuccess extends AuthState {
  const AuthLoginSuccess();
}

final class AuthLoginFailure extends AuthState {
  const AuthLoginFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
