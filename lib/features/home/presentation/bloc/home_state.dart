import 'package:equatable/equatable.dart';

import '../../domain/entities/home_feed.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

final class HomeInitial extends HomeState {
  const HomeInitial();
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeLoaded extends HomeState {
  const HomeLoaded({
    required this.feed,
    this.isServicesExpanded = false,
    this.navIndex = 0,
    this.carouselIndex = 0,
  });

  final HomeFeed feed;
  final bool isServicesExpanded;
  final int navIndex;
  final int carouselIndex;

  HomeLoaded copyWith({
    HomeFeed? feed,
    bool? isServicesExpanded,
    int? navIndex,
    int? carouselIndex,
  }) {
    return HomeLoaded(
      feed: feed ?? this.feed,
      isServicesExpanded: isServicesExpanded ?? this.isServicesExpanded,
      navIndex: navIndex ?? this.navIndex,
      carouselIndex: carouselIndex ?? this.carouselIndex,
    );
  }

  @override
  List<Object?> get props => [
    feed,
    isServicesExpanded,
    navIndex,
    carouselIndex,
  ];
}

final class HomeError extends HomeState {
  const HomeError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
