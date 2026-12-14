import '../models/banner_model.dart';
import '../models/course_model.dart';

/// العقد الذي يعتمد عليه الـ Bloc. لاحقاً نضيف ApiHomeRepository (http).
abstract interface class HomeRepository {
  Future<List<BannerModel>> getBanners();
  Future<List<CourseModel>> getCourses();
}
