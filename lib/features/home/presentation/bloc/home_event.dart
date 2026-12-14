part of 'home_bloc.dart';

sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

/// أول تحميل للشاشة.
final class HomeStarted extends HomeEvent {
  const HomeStarted();
}

/// سحب للتحديث.
final class HomeRefreshed extends HomeEvent {
  const HomeRefreshed();
}
