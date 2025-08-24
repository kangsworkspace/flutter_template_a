part of 'home_bloc.dart';

sealed class HomeEvent {
  const HomeEvent();
}

final class HomeInitiate extends HomeEvent {
  const HomeInitiate();
}