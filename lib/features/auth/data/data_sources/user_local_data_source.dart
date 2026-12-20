import 'package:sqflite/sqflite.dart';

import '../../../../core/appdatabase/app_database.dart';
import '../models/app_user_model.dart';

final class UserLocalDataSource {
  const UserLocalDataSource(this._appDatabase);
  final AppDatabase _appDatabase;

  Future<AppUserModel?> getFirstUser() async {
    final database = await _appDatabase.database;
    final rows = await database.query('users', limit: 1);
    if (rows.isEmpty) return null;
    return AppUserModel.fromMap(rows.first);
  }

  Future<AppUserModel> insertUser({
    required String name,
    required String phone,
  }) async {
    final database = await _appDatabase.database;
    final id = await database.insert('users', {
      'name': name,
      'phone': phone,
      'created_at': DateTime.now().toUtc().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.abort);
    return AppUserModel(id: id, name: name, phone: phone);
  }
}
