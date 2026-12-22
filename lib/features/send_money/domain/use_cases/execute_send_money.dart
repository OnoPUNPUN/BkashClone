import '../entities/send_money_contact.dart';
import '../entities/send_money_receipt.dart';
import '../repositories/send_money_repository.dart';

class ExecuteSendMoney {
  const ExecuteSendMoney(this._repository);

  final SendMoneyRepository _repository;

  Future<SendMoneyReceipt> call({
    required SendMoneyContact recipient,
    required double amount,
    required double charge,
    required String reference,
  }) {
    return _repository.sendMoney(
      recipient: recipient,
      amount: amount,
      charge: charge,
      reference: reference.trim(),
    );
  }
}
