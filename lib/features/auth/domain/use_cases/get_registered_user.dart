import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';

final class GetRegisteredUser {
  const GetRegisteredUser(this._repository);
  final AuthRepository _repository;
  Future<AppUser?> call() => _repository.getRegisteredUser();
}
