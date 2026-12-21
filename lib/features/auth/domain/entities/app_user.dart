import 'package:equatable/equatable.dart';

class AppUser extends Equatable {
  const AppUser({
    required this.id,
    required this.name,
    required this.phone,
    required this.pin,
    this.balance = 10000.0,
  });

  final int id;
  final String name;
  final String phone;
  final String pin;
  final double balance;

  @override
  List<Object?> get props => [id, name, phone, pin, balance];
}
