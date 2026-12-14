import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/banner_model.dart';
import '../../data/models/course_model.dart';
import '../../data/repositories/home_repository.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._repository) : super(const HomeState()) {
    on<HomeStarted>(_onLoad);
    on<HomeRefreshed>(_onLoad);
  }

  final HomeRepository _repository;

  Future<void> _onLoad(HomeEvent event, Emitter<HomeState> emit) async {
    // أول تحميل => loading (سكلتون)، السحب للتحديث => refreshing (البيانات تبقى ظاهرة)
    emit(state.copyWith(
      status: event is HomeStarted ? HomeStatus.loading : HomeStatus.refreshing,
    ));

    try {
      final (banners, courses) =
          await (_repository.getBanners(), _repository.getCourses()).wait;

      emit(state.copyWith(
        status: HomeStatus.success,
        banners: banners,
        courses: courses,
      ));
    } catch (_) {
      emit(state.copyWith(
        status: HomeStatus.failure,
        errorMessage: 'تعذر تحميل البيانات، تحقق من الاتصال بالإنترنت',
      ));
    }
  }
}
