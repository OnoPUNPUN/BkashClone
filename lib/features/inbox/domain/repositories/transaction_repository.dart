import '../entities/app_transaction.dart';

abstract interface class TransactionRepository {
  Future<List<AppTransaction>> getTransactions();
  Future<void> saveTransaction(AppTransaction transaction);
}
