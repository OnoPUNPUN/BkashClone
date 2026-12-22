import 'package:equatable/equatable.dart';

import '../../domain/entities/send_money_contact.dart';

sealed class SendMoneyEvent extends Equatable {
  const SendMoneyEvent();

  @override
  List<Object?> get props => [];
}

final class SendMoneyStarted extends SendMoneyEvent {
  const SendMoneyStarted();
}

final class SendMoneySearchChanged extends SendMoneyEvent {
  const SendMoneySearchChanged(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}

final class SendMoneyRecipientSelected extends SendMoneyEvent {
  const SendMoneyRecipientSelected(this.recipient);

  final SendMoneyContact recipient;

  @override
  List<Object?> get props => [recipient];
}

final class SendMoneyAmountChanged extends SendMoneyEvent {
  const SendMoneyAmountChanged(this.amount);

  final double amount;

  @override
  List<Object?> get props => [amount];
}

final class SendMoneyPurposeSelected extends SendMoneyEvent {
  const SendMoneyPurposeSelected(this.purposeId);

  final String purposeId;

  @override
  List<Object?> get props => [purposeId];
}

final class SendMoneyPriyoToggled extends SendMoneyEvent {
  const SendMoneyPriyoToggled();
}

final class SendMoneyReferenceChanged extends SendMoneyEvent {
  const SendMoneyReferenceChanged(this.reference);

  final String reference;

  @override
  List<Object?> get props => [reference];
}

final class SendMoneyPinSubmitted extends SendMoneyEvent {
  const SendMoneyPinSubmitted(this.pin);

  final String pin;

  @override
  List<Object?> get props => [pin];
}

final class SendMoneyConfirmed extends SendMoneyEvent {
  const SendMoneyConfirmed();
}

final class SendMoneyStatusCleared extends SendMoneyEvent {
  const SendMoneyStatusCleared();
}
