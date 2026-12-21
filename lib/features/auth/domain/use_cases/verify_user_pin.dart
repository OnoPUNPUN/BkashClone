import '../repositories/auth_repository.dart';

final class VerifyUserPin {
  const VerifyUserPin(this._repository);
  final AuthRepository _repository;

  Future<bool> call(String pin) => _repository.verifyPin(pin.trim());
}
