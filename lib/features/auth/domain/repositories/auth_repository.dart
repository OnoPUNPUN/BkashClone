import '../entities/app_user.dart';

abstract interface class AuthRepository {
  Future<AppUser?> getRegisteredUser();
  Future<AppUser> register({
    required String name,
    required String phone,
    required String pin,
  });
  Future<bool> verifyPin(String pin);
}
