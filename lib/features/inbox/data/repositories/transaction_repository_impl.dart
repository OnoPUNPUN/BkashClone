import '../../domain/entities/app_transaction.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../data_sources/transaction_local_data_source.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  const TransactionRepositoryImpl(this._localDataSource);

  final TransactionLocalDataSource _localDataSource;

  @override
  Future<List<AppTransaction>> getTransactions() => _localDataSource.fetchAll();

  @override
  Future<void> saveTransaction(AppTransaction transaction) {
    return _localDataSource.insert(transaction);
  }
}
