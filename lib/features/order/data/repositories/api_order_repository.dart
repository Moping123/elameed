import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_config.dart';
import 'order_repository.dart';

/// يرسل الطلب إلى POST /api/orders/create.php كـ form-data.
class ApiOrderRepository implements OrderRepository {
  ApiOrderRepository({ApiClient? client}) : _client = client ?? ApiClient();

  final ApiClient _client;

  @override
  Future<void> createOrder({
    required String studentName,
    required String studentPhone,
    required String residence,
    required int courseId,
    required int groupId,
  }) async {
    // الباك اند يرجع فقط {"status":"success"} بدون data، فقط نتأكد أنها ما رمت استثناء.
    await _client.postForm(
      ApiConfig.uri('/orders/create.php'),
      {
        'student_name': studentName,
        'student_phone': studentPhone,
        'residence': residence,
        'course_id': '$courseId',
        'group_id': '$groupId',
      },
    );
  }
}
