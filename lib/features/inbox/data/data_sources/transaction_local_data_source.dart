import '../../../../core/appdatabase/transaction_database.dart';
import '../../domain/entities/app_transaction.dart';

abstract interface class TransactionLocalDataSource {
  Future<List<AppTransaction>> fetchAll();
  Future<void> insert(AppTransaction transaction);
}

class TransactionLocalDataSourceImpl implements TransactionLocalDataSource {
  const TransactionLocalDataSourceImpl(this._database);

  final TransactionDatabase _database;

  @override
  Future<List<AppTransaction>> fetchAll() async {
    final db = await _database.database;
    final rows = await db.query('transactions', orderBy: 'id DESC');
    return rows.map((row) {
      return AppTransaction(
        id: row['id'] as int?,
        title: row['title']! as String,
        account: row['account']! as String,
        transactionId: row['transaction_id']! as String,
        amount: (row['amount']! as num).toDouble(),
        charge: (row['charge']! as num).toDouble(),
        reference: row['reference']! as String,
        iconPath: row['icon_path']! as String,
        isDebit: (row['is_debit']! as int) == 1,
        createdAt: DateTime.parse(row['created_at']! as String),
      );
    }).toList();
  }

  @override
  Future<void> insert(AppTransaction transaction) async {
    final db = await _database.database;
    await db.insert('transactions', {
      'title': transaction.title,
      'account': transaction.account,
      'transaction_id': transaction.transactionId,
      'amount': transaction.amount,
      'charge': transaction.charge,
      'reference': transaction.reference,
      'icon_path': transaction.iconPath,
      'is_debit': transaction.isDebit ? 1 : 0,
      'created_at': transaction.createdAt.toUtc().toIso8601String(),
    });
  }
}
