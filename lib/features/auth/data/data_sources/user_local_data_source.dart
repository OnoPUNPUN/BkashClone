import 'package:sqflite/sqflite.dart';

import '../../../../core/appdatabase/app_database.dart';
import '../models/app_user_model.dart';

final class UserLocalDataSource {
  const UserLocalDataSource(this._appDatabase);
  final AppDatabase _appDatabase;

  static const double initialBalance = 10000.0;

  Future<AppUserModel?> getFirstUser() async {
    final database = await _appDatabase.database;
    final rows = await database.query('users', limit: 1);
    if (rows.isEmpty) return null;
    return AppUserModel.fromMap(rows.first);
  }

  Future<AppUserModel> insertUser({
    required String name,
    required String phone,
    required String pin,
  }) async {
    final database = await _appDatabase.database;
    final id = await database.insert('users', {
      'name': name,
      'phone': phone,
      'pin': pin,
      'balance': initialBalance,
      'created_at': DateTime.now().toUtc().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.abort);
    return AppUserModel(
      id: id,
      name: name,
      phone: phone,
      pin: pin,
      balance: initialBalance,
    );
  }

  Future<void> updateBalance(double newBalance) async {
    final database = await _appDatabase.database;
    await database.update(
      'users',
      {'balance': newBalance},
      where: 'id = ?',
      whereArgs: [1],
    );
  }
}
