part of 'home_bloc.dart';

enum HomeStatus { initial, loading, refreshing, success, failure }

final class HomeState extends Equatable {
  const HomeState({
    this.status = HomeStatus.initial,
    this.banners = const [],
    this.courses = const [],
    this.errorMessage,
  });

  final HomeStatus status;
  final List<BannerModel> banners;
  final List<CourseModel> courses;
  final String? errorMessage;

  bool get hasData => banners.isNotEmpty || courses.isNotEmpty;

  /// ملاحظة: errorMessage لا يُحتفظ به تلقائياً، فيُمسح مع أي حالة جديدة.
  HomeState copyWith({
    HomeStatus? status,
    List<BannerModel>? banners,
    List<CourseModel>? courses,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      banners: banners ?? this.banners,
      courses: courses ?? this.courses,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, banners, courses, errorMessage];
}
