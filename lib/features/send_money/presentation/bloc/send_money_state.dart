import 'package:equatable/equatable.dart';

import '../../../../core/utils/transaction_charge_calculator.dart';
import '../../domain/entities/send_money_contact.dart';
import '../../domain/entities/send_money_purpose.dart';
import '../../domain/entities/send_money_receipt.dart';

enum SendMoneyStatus {
  initial,
  loading,
  ready,
  pinVerified,
  submitting,
  success,
  failure,
}

class SendMoneyState extends Equatable {
  const SendMoneyState({
    this.status = SendMoneyStatus.initial,
    this.contacts = const [],
    this.filteredContacts = const [],
    this.purposes = const [],
    this.searchQuery = '',
    this.availableBalance = 0.0,
    this.selectedRecipient,
    this.amount = 0.0,
    this.charge = 5.0,
    this.selectedPurposeId = 'send_money',
    this.isPriyoAdded = false,
    this.reference = '',
    this.receipt,
    this.errorMessage,
  });

  final SendMoneyStatus status;
  final List<SendMoneyContact> contacts;
  final List<SendMoneyContact> filteredContacts;
  final List<SendMoneyPurpose> purposes;
  final String searchQuery;
  final double availableBalance;
  final SendMoneyContact? selectedRecipient;
  final double amount;
  final double charge;
  final String selectedPurposeId;
  final bool isPriyoAdded;
  final String reference;
  final SendMoneyReceipt? receipt;
  final String? errorMessage;

  double get calculatedCharge =>
      TransactionChargeCalculator.calculateSendMoneyCharge(amount);
  double get effectiveCharge => isPriyoAdded ? 0.0 : calculatedCharge;
  double get total => amount + effectiveCharge;
  double get projectedNewBalance => availableBalance - total;
  bool get isAmountWithinBalance => amount <= availableBalance;
  bool get isAmountValid =>
      amount >= TransactionChargeCalculator.minSendMoneyAmount &&
      total <= availableBalance;

  SendMoneyState copyWith({
    SendMoneyStatus? status,
    List<SendMoneyContact>? contacts,
    List<SendMoneyContact>? filteredContacts,
    List<SendMoneyPurpose>? purposes,
    String? searchQuery,
    double? availableBalance,
    SendMoneyContact? selectedRecipient,
    double? amount,
    double? charge,
    String? selectedPurposeId,
    bool? isPriyoAdded,
    String? reference,
    SendMoneyReceipt? receipt,
    String? errorMessage,
  }) {
    return SendMoneyState(
      status: status ?? this.status,
      contacts: contacts ?? this.contacts,
      filteredContacts: filteredContacts ?? this.filteredContacts,
      purposes: purposes ?? this.purposes,
      searchQuery: searchQuery ?? this.searchQuery,
      availableBalance: availableBalance ?? this.availableBalance,
      selectedRecipient: selectedRecipient ?? this.selectedRecipient,
      amount: amount ?? this.amount,
      charge: charge ?? this.charge,
      selectedPurposeId: selectedPurposeId ?? this.selectedPurposeId,
      isPriyoAdded: isPriyoAdded ?? this.isPriyoAdded,
      reference: reference ?? this.reference,
      receipt: receipt ?? this.receipt,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    contacts,
    filteredContacts,
    purposes,
    searchQuery,
    availableBalance,
    selectedRecipient,
    amount,
    charge,
    selectedPurposeId,
    isPriyoAdded,
    reference,
    receipt,
    errorMessage,
  ];
}
