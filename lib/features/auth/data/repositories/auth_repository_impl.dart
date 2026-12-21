import 'package:sqflite/sqflite.dart';

import '../../../../core/errors/app_failure.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_sources/user_local_data_source.dart';

final class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._localDataSource);
  final UserLocalDataSource _localDataSource;

  @override
  Future<AppUser?> getRegisteredUser() async {
    try {
      return await _localDataSource.getFirstUser();
    } catch (error) {
      throw StorageFailure('Could not load the registered user', cause: error);
    }
  }

  @override
  Future<AppUser> register({
    required String name,
    required String phone,
    required String pin,
  }) async {
    if (await getRegisteredUser() != null) {
      throw const UnexpectedFailure(
        'A user is already registered on this device.',
      );
    }
    try {
      return await _localDataSource.insertUser(
        name: name,
        phone: phone,
        pin: pin,
      );
    } on DatabaseException catch (error) {
      throw StorageFailure('Could not register this user', cause: error);
    }
  }

  @override
  Future<bool> verifyPin(String pin) async {
    final user = await getRegisteredUser();
    if (user == null) {
      throw const UnexpectedFailure('No registered user found on this device.');
    }
    return user.pin == pin;
  }
}
