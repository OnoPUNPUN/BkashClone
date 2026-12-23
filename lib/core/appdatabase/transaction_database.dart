import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';

final class TransactionDatabase {
  TransactionDatabase._();

  static final TransactionDatabase instance = TransactionDatabase._();
  static const _databaseName = 'bkash_transactions.db';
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
          CREATE TABLE transactions (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            account TEXT NOT NULL,
            transaction_id TEXT NOT NULL,
            amount REAL NOT NULL,
            charge REAL NOT NULL DEFAULT 0.0,
            reference TEXT NOT NULL,
            icon_path TEXT NOT NULL,
            is_debit INTEGER NOT NULL DEFAULT 1,
            created_at TEXT NOT NULL
          )
        ''');
      },
    );
    _database = opened;
    return opened;
  }
}
