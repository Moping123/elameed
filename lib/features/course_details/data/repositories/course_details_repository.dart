import '../models/course_details_model.dart';

abstract interface class CourseDetailsRepository {
  Future<CourseDetailsModel> getCourseDetails(int courseId);
}
