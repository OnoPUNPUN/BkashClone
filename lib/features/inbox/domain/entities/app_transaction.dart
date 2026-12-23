import 'package:equatable/equatable.dart';

class AppTransaction extends Equatable {
  const AppTransaction({
    this.id,
    required this.title,
    required this.account,
    required this.transactionId,
    required this.amount,
    required this.charge,
    required this.reference,
    required this.iconPath,
    required this.isDebit,
    required this.createdAt,
  });

  final int? id;
  final String title;
  final String account;
  final String transactionId;
  final double amount;
  final double charge;
  final String reference;
  final String iconPath;
  final bool isDebit;
  final DateTime createdAt;

  @override
  List<Object?> get props => [
    id,
    title,
    account,
    transactionId,
    amount,
    charge,
    reference,
    iconPath,
    isDebit,
    createdAt,
  ];
}
