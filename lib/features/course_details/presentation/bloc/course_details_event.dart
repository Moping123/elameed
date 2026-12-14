part of 'course_details_bloc.dart';

sealed class CourseDetailsEvent extends Equatable {
  const CourseDetailsEvent();

  @override
  List<Object?> get props => [];
}

final class CourseDetailsStarted extends CourseDetailsEvent {
  const CourseDetailsStarted(this.courseId);

  final int courseId;

  @override
  List<Object?> get props => [courseId];
}

/// عند اختيار الطالب لقروب موعد مختلف.
final class CourseGroupSelected extends CourseDetailsEvent {
  const CourseGroupSelected(this.groupId);

  final int groupId;

  @override
  List<Object?> get props => [groupId];
}
