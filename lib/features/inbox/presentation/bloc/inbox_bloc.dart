import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/use_cases/get_transactions.dart';
import 'inbox_events.dart';
import 'inbox_state.dart';

final class InboxBloc extends Bloc<InboxEvent, InboxState> {
  InboxBloc(this._getTransactions) : super(const InboxInitial()) {
    on<InboxStarted>(_onStarted);
  }

  final GetTransactions _getTransactions;

  Future<void> _onStarted(
    InboxStarted event,
    Emitter<InboxState> emit,
  ) async {
    emit(const InboxLoading());
    try {
      final transactions = await _getTransactions();
      emit(InboxLoaded(transactions: transactions));
    } catch (error) {
      emit(InboxError(error.toString()));
    }
  }
}
