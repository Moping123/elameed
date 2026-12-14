import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/course_details_model.dart';
import '../../data/models/course_group_model.dart';
import '../../data/repositories/course_details_repository.dart';

part 'course_details_event.dart';
part 'course_details_state.dart';

class CourseDetailsBloc extends Bloc<CourseDetailsEvent, CourseDetailsState> {
  CourseDetailsBloc(this._repository) : super(const CourseDetailsState()) {
    on<CourseDetailsStarted>(_onStarted);
    on<CourseGroupSelected>(_onGroupSelected);
  }

  final CourseDetailsRepository _repository;

  Future<void> _onStarted(
    CourseDetailsStarted event,
    Emitter<CourseDetailsState> emit,
  ) async {
    emit(state.copyWith(status: CourseDetailsStatus.loading));
    try {
      final course = await _repository.getCourseDetails(event.courseId);
      emit(state.copyWith(
        status: CourseDetailsStatus.success,
        course: course,
        // نختار أول قروب افتراضياً لتسهيل الطلب
        selectedGroupId:
            course.groups.isNotEmpty ? course.groups.first.id : null,
      ));
    } catch (_) {
      emit(state.copyWith(
        status: CourseDetailsStatus.failure,
        errorMessage: 'تعذر تحميل تفاصيل الكورس، تحقق من الاتصال بالإنترنت',
      ));
    }
  }

  void _onGroupSelected(
    CourseGroupSelected event,
    Emitter<CourseDetailsState> emit,
  ) {
    emit(state.copyWith(selectedGroupId: event.groupId));
  }
}
