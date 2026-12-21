import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/use_cases/get_home_feed.dart';
import 'home_events.dart';
import 'home_state.dart';

final class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._getHomeFeed) : super(const HomeInitial()) {
    on<HomeStarted>(_onStarted);
    on<HomeServicesExpandToggled>(_onServicesExpandToggled);
    on<HomeNavTabChanged>(_onNavTabChanged);
    on<HomeCarouselPageChanged>(_onCarouselPageChanged);
  }

  final GetHomeFeed _getHomeFeed;

  Future<void> _onStarted(HomeStarted event, Emitter<HomeState> emit) async {
    emit(const HomeLoading());
    try {
      final feed = await _getHomeFeed();
      emit(HomeLoaded(feed: feed));
    } catch (error) {
      emit(HomeError(error.toString()));
    }
  }

  void _onServicesExpandToggled(
    HomeServicesExpandToggled event,
    Emitter<HomeState> emit,
  ) {
    final current = state;
    if (current is HomeLoaded) {
      emit(current.copyWith(isServicesExpanded: !current.isServicesExpanded));
    }
  }

  void _onNavTabChanged(HomeNavTabChanged event, Emitter<HomeState> emit) {
    final current = state;
    if (current is HomeLoaded && current.navIndex != event.index) {
      emit(current.copyWith(navIndex: event.index));
    }
  }

  void _onCarouselPageChanged(
    HomeCarouselPageChanged event,
    Emitter<HomeState> emit,
  ) {
    final current = state;
    if (current is HomeLoaded && current.carouselIndex != event.index) {
      emit(current.copyWith(carouselIndex: event.index));
    }
  }
}
