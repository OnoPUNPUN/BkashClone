import 'package:equatable/equatable.dart';

class AppUser extends Equatable {
  const AppUser({required this.id, required this.name, required this.phone});

  final int id;
  final String name;
  final String phone;

  @override
  List<Object?> get props => [id, name, phone];
}
