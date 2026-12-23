import 'package:equatable/equatable.dart';

sealed class InboxEvent extends Equatable {
  const InboxEvent();

  @override
  List<Object?> get props => [];
}

final class InboxStarted extends InboxEvent {
  const InboxStarted();
}
