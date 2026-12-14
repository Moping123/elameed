part of 'course_details_bloc.dart';

enum CourseDetailsStatus { initial, loading, success, failure }

final class CourseDetailsState extends Equatable {
  const CourseDetailsState({
    this.status = CourseDetailsStatus.initial,
    this.course,
    this.selectedGroupId,
    this.errorMessage,
  });

  final CourseDetailsStatus status;
  final CourseDetailsModel? course;
  final int? selectedGroupId;
  final String? errorMessage;

  CourseGroupModel? get selectedGroup {
    final groups = course?.groups ?? const [];
    if (groups.isEmpty) return null;
    return groups.firstWhere(
      (g) => g.id == selectedGroupId,
      orElse: () => groups.first,
    );
  }

  CourseDetailsState copyWith({
    CourseDetailsStatus? status,
    CourseDetailsModel? course,
    int? selectedGroupId,
    String? errorMessage,
  }) {
    return CourseDetailsState(
      status: status ?? this.status,
      course: course ?? this.course,
      selectedGroupId: selectedGroupId ?? this.selectedGroupId,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, course, selectedGroupId, errorMessage];
}
