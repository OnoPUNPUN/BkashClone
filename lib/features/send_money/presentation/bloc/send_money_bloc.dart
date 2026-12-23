import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/send_money_repository.dart';
import '../../domain/use_cases/execute_send_money.dart';
import '../../domain/use_cases/get_send_money_contacts.dart';
import 'send_money_events.dart';
import 'send_money_state.dart';

final class SendMoneyBloc extends Bloc<SendMoneyEvent, SendMoneyState> {
  SendMoneyBloc(
    this._getContacts,
    this._executeSendMoney,
    this._repository,
  ) : super(const SendMoneyState()) {
    on<SendMoneyStarted>(_onStarted);
    on<SendMoneySearchChanged>(_onSearchChanged);
    on<SendMoneyRecipientSelected>(_onRecipientSelected);
    on<SendMoneyAmountChanged>(_onAmountChanged);
    on<SendMoneyPurposeSelected>(_onPurposeSelected);
    on<SendMoneyPriyoToggled>(_onPriyoToggled);
    on<SendMoneyReferenceChanged>(_onReferenceChanged);
    on<SendMoneyPinSubmitted>(_onPinSubmitted);
    on<SendMoneyConfirmed>(_onConfirmed);
    on<SendMoneyStatusCleared>(_onStatusCleared);
  }

  final GetSendMoneyContacts _getContacts;
  final ExecuteSendMoney _executeSendMoney;
  final SendMoneyRepository _repository;

  Future<void> _onStarted(
    SendMoneyStarted event,
    Emitter<SendMoneyState> emit,
  ) async {
    emit(state.copyWith(status: SendMoneyStatus.loading));
    try {
      final contacts = await _getContacts();
      final purposes = _repository.getPurposes();
      final balance = await _repository.getAvailableBalance();
      emit(
        state.copyWith(
          status: SendMoneyStatus.ready,
          contacts: contacts,
          filteredContacts: contacts,
          purposes: purposes,
          availableBalance: balance,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: SendMoneyStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  void _onSearchChanged(
    SendMoneySearchChanged event,
    Emitter<SendMoneyState> emit,
  ) {
    final query = event.query.trim().toLowerCase();
    final filtered = query.isEmpty
        ? state.contacts
        : state.contacts
              .where(
                (c) =>
                    c.name.toLowerCase().contains(query) ||
                    c.phone.contains(query),
              )
              .toList();
    emit(state.copyWith(searchQuery: event.query, filteredContacts: filtered));
  }

  void _onRecipientSelected(
    SendMoneyRecipientSelected event,
    Emitter<SendMoneyState> emit,
  ) {
    emit(
      state.copyWith(
        status: SendMoneyStatus.ready,
        selectedRecipient: event.recipient,
      ),
    );
  }

  void _onAmountChanged(
    SendMoneyAmountChanged event,
    Emitter<SendMoneyState> emit,
  ) {
    emit(state.copyWith(status: SendMoneyStatus.ready, amount: event.amount));
  }

  void _onPurposeSelected(
    SendMoneyPurposeSelected event,
    Emitter<SendMoneyState> emit,
  ) {
    emit(state.copyWith(selectedPurposeId: event.purposeId));
  }

  void _onPriyoToggled(
    SendMoneyPriyoToggled event,
    Emitter<SendMoneyState> emit,
  ) {
    emit(state.copyWith(isPriyoAdded: !state.isPriyoAdded));
  }

  void _onReferenceChanged(
    SendMoneyReferenceChanged event,
    Emitter<SendMoneyState> emit,
  ) {
    emit(state.copyWith(reference: event.reference));
  }

  Future<void> _onPinSubmitted(
    SendMoneyPinSubmitted event,
    Emitter<SendMoneyState> emit,
  ) async {
    try {
      final isValid = await _repository.verifyPin(event.pin);
      if (!isValid) {
        emit(
          state.copyWith(
            status: SendMoneyStatus.failure,
            errorMessage: 'Incorrect bKash PIN. Please try again.',
          ),
        );
        return;
      }
      if (state.total > state.availableBalance) {
        emit(
          state.copyWith(
            status: SendMoneyStatus.failure,
            errorMessage: "You don't have enough balance",
          ),
        );
        return;
      }
      emit(state.copyWith(status: SendMoneyStatus.pinVerified));
    } catch (error) {
      emit(
        state.copyWith(
          status: SendMoneyStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  Future<void> _onConfirmed(
    SendMoneyConfirmed event,
    Emitter<SendMoneyState> emit,
  ) async {
    final recipient = state.selectedRecipient;
    if (recipient == null) return;

    emit(state.copyWith(status: SendMoneyStatus.submitting));
    try {
      final receipt = await _executeSendMoney(
        recipient: recipient,
        amount: state.amount,
        charge: state.effectiveCharge,
        reference: state.reference,
      );
      emit(
        state.copyWith(
          status: SendMoneyStatus.success,
          receipt: receipt,
          availableBalance: receipt.newBalance,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: SendMoneyStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  void _onStatusCleared(
    SendMoneyStatusCleared event,
    Emitter<SendMoneyState> emit,
  ) {
    emit(state.copyWith(status: SendMoneyStatus.ready));
  }
}
