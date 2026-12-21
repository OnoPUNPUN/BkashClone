import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';

final class RegisterUser {
  const RegisterUser(this._repository);
  final AuthRepository _repository;

  Future<AppUser> call({
    required String name,
    required String phone,
    required String pin,
  }) {
    return _repository.register(
      name: name.trim(),
      phone: phone.trim(),
      pin: pin.trim(),
    );
  }
}
