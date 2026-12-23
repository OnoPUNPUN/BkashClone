import 'package:equatable/equatable.dart';

import '../../domain/entities/app_transaction.dart';

sealed class InboxState extends Equatable {
  const InboxState();

  @override
  List<Object?> get props => [];
}

final class InboxInitial extends InboxState {
  const InboxInitial();
}

final class InboxLoading extends InboxState {
  const InboxLoading();
}

final class InboxLoaded extends InboxState {
  const InboxLoaded({required this.transactions});

  final List<AppTransaction> transactions;

  @override
  List<Object?> get props => [transactions];
}

final class InboxError extends InboxState {
  const InboxError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
