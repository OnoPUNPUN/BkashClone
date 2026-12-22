import 'package:equatable/equatable.dart';

import 'send_money_contact.dart';

class SendMoneyReceipt extends Equatable {
  const SendMoneyReceipt({
    required this.recipient,
    required this.amount,
    required this.charge,
    required this.total,
    required this.newBalance,
    required this.reference,
    required this.transactionId,
    required this.timestamp,
  });

  final SendMoneyContact recipient;
  final double amount;
  final double charge;
  final double total;
  final double newBalance;
  final String reference;
  final String transactionId;
  final DateTime timestamp;

  @override
  List<Object?> get props => [
    recipient,
    amount,
    charge,
    total,
    newBalance,
    reference,
    transactionId,
    timestamp,
  ];
}
