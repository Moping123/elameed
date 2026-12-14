/// العقد الذي يعتمد عليه OrderFormBloc.
abstract interface class OrderRepository {
  /// يرسل طلب تسجيل جديد. الباك اند يرجع فقط {"status":"success"} بدون بيانات إضافية.
  Future<void> createOrder({
    required String studentName,
    required String studentPhone,
    required String residence,
    required int courseId,
    required int groupId,
  });
}
