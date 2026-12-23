import 'dart:math';

import '../../../../core/errors/app_failure.dart';
import '../../../../core/gen/assets.gen.dart';
import '../../../auth/data/data_sources/user_local_data_source.dart';
import '../../../inbox/domain/entities/app_transaction.dart';
import '../../../inbox/domain/repositories/transaction_repository.dart';
import '../../domain/entities/send_money_contact.dart';
import '../../domain/entities/send_money_purpose.dart';
import '../../domain/entities/send_money_receipt.dart';
import '../../domain/repositories/send_money_repository.dart';
import '../data_sources/send_money_local_data_source.dart';

class SendMoneyRepositoryImpl implements SendMoneyRepository {
  const SendMoneyRepositoryImpl(
    this._localDataSource,
    this._userLocalDataSource,
    this._transactionRepository,
  );

  final SendMoneyLocalDataSource _localDataSource;
  final UserLocalDataSource _userLocalDataSource;
  final TransactionRepository _transactionRepository;

  @override
  Future<List<SendMoneyContact>> getContacts() async {
    final user = await _userLocalDataSource.getFirstUser();
    return _localDataSource.fetchContacts(
      myName: user?.name ?? '',
      myPhone: user?.phone ?? '',
    );
  }

  @override
  List<SendMoneyPurpose> getPurposes() => _localDataSource.fetchPurposes();

  @override
  Future<double> getAvailableBalance() async {
    final user = await _userLocalDataSource.getFirstUser();
    return user?.balance ?? 0.0;
  }

  @override
  Future<bool> verifyPin(String pin) async {
    final user = await _userLocalDataSource.getFirstUser();
    if (user == null) {
      throw const UnexpectedFailure('No registered user found.');
    }
    return user.pin == pin;
  }

  @override
  Future<SendMoneyReceipt> sendMoney({
    required SendMoneyContact recipient,
    required double amount,
    required double charge,
    required String reference,
  }) async {
    final user = await _userLocalDataSource.getFirstUser();
    if (user == null) {
      throw const UnexpectedFailure('No registered user found.');
    }

    final total = amount + charge;
    if (total > user.balance) {
      throw const UnexpectedFailure('Insufficient balance.');
    }

    final newBalance = user.balance - total;
    await _userLocalDataSource.updateBalance(newBalance);

    final now = DateTime.now();
    final txId = _generateTransactionId();
    final normalizedReference = reference.isEmpty ? 'N/A' : reference;

    await _transactionRepository.saveTransaction(
      AppTransaction(
        title: 'Send Money',
        account: '${recipient.name} (${recipient.phone})',
        transactionId: txId,
        amount: amount,
        charge: charge,
        reference: normalizedReference,
        iconPath: Assets.images.sendMoney.path,
        isDebit: true,
        createdAt: now,
      ),
    );

    return SendMoneyReceipt(
      recipient: recipient,
      amount: amount,
      charge: charge,
      total: total,
      newBalance: newBalance,
      reference: normalizedReference,
      transactionId: txId,
      timestamp: now,
    );
  }

  String _generateTransactionId() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    return List.generate(
      10,
      (_) => chars[random.nextInt(chars.length)],
    ).join();
  }
}
