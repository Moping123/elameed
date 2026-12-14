import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_config.dart';
import '../models/banner_model.dart';
import '../models/course_model.dart';
import 'home_repository.dart';

/// يجلب البيانات من GET /api/banners.php و GET /api/courses/list.php
class ApiHomeRepository implements HomeRepository {
  ApiHomeRepository({ApiClient? client}) : _client = client ?? ApiClient();

  final ApiClient _client;

  @override
  Future<List<BannerModel>> getBanners() async {
    final data = await _client.get(ApiConfig.uri('/banners.php'));
    return (data as List)
        .cast<Map<String, dynamic>>()
        .map(BannerModel.fromJson)
        .toList();
  }

  @override
  Future<List<CourseModel>> getCourses() async {
    final data = await _client.get(ApiConfig.uri('/courses/list.php'));
    return (data as List)
        .cast<Map<String, dynamic>>()
        .map(CourseModel.fromJson)
        .toList();
  }
}
