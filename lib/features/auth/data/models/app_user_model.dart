import '../../domain/entities/app_user.dart';

final class AppUserModel extends AppUser {
  const AppUserModel({
    required super.id,
    required super.name,
    required super.phone,
  });

  factory AppUserModel.fromMap(Map<String, Object?> map) {
    return AppUserModel(
      id: map['id']! as int,
      name: map['name']! as String,
      phone: map['phone']! as String,
    );
  }
}
