import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_config.dart';
import '../models/course_details_model.dart';
import 'course_details_repository.dart';

/// يجلب البيانات من GET /api/courses/details.php?id=
class ApiCourseDetailsRepository implements CourseDetailsRepository {
  ApiCourseDetailsRepository({ApiClient? client}) : _client = client ?? ApiClient();

  final ApiClient _client;

  @override
  Future<CourseDetailsModel> getCourseDetails(int courseId) async {
    final data = await _client.postForm(
      ApiConfig.uri('/courses/details.php'),
      {'id': '$courseId'},
    );
    return CourseDetailsModel.fromJson(data as Map<String, dynamic>);
  }
}
