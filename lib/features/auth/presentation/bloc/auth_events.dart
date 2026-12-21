import 'package:equatable/equatable.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

final class RegisterRequested extends AuthEvent {
  const RegisterRequested({
    required this.name,
    required this.phone,
    required this.pin,
  });

  final String name;
  final String phone;
  final String pin;

  @override
  List<Object?> get props => [name, phone, pin];
}

final class LoginRequested extends AuthEvent {
  const LoginRequested({required this.pin});

  final String pin;

  @override
  List<Object?> get props => [pin];
}
