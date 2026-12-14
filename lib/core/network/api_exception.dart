/// استثناء موحّد لأي خطأ قادم من الـ API (شبكة أو استجابة success=false).
class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}
