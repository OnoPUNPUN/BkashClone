import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';

final class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();
  static const _databaseName = 'bkash_clone.db';
  static const _databaseVersion = 1;

  Database? _database;

  Future<Database> get database async {
    if (_database case final database?) return database;
    final databasePath = await getDatabasesPath();
    final opened = await openDatabase(
      path.join(databasePath, _databaseName),
      version: _databaseVersion,
      onCreate: (database, version) async {
        await database.execute('''
          CREATE TABLE users (
            id INTEGER PRIMARY KEY CHECK (id = 1),
            name TEXT NOT NULL,
            phone TEXT NOT NULL UNIQUE,
            created_at TEXT NOT NULL
          )
        ''');
      },
    );
    _database = opened;
    return opened;
  }
}
