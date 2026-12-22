import '../entities/send_money_contact.dart';
import '../repositories/send_money_repository.dart';

class GetSendMoneyContacts {
  const GetSendMoneyContacts(this._repository);

  final SendMoneyRepository _repository;

  Future<List<SendMoneyContact>> call() => _repository.getContacts();
}
