import 'package:equatable/equatable.dart';

sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

final class HomeStarted extends HomeEvent {
  const HomeStarted();
}

final class HomeServicesExpandToggled extends HomeEvent {
  const HomeServicesExpandToggled();
}

final class HomeNavTabChanged extends HomeEvent {
  const HomeNavTabChanged(this.index);

  final int index;

  @override
  List<Object?> get props => [index];
}

final class HomeCarouselPageChanged extends HomeEvent {
  const HomeCarouselPageChanged(this.index);

  final int index;

  @override
  List<Object?> get props => [index];
}
