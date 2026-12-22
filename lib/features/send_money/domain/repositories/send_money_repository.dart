import '../entities/send_money_contact.dart';
import '../entities/send_money_purpose.dart';
import '../entities/send_money_receipt.dart';

abstract interface class SendMoneyRepository {
  Future<List<SendMoneyContact>> getContacts();
  List<SendMoneyPurpose> getPurposes();
  Future<double> getAvailableBalance();
  Future<bool> verifyPin(String pin);
  Future<SendMoneyReceipt> sendMoney({
    required SendMoneyContact recipient,
    required double amount,
    required double charge,
    required String reference,
  });
}
