/// عنوان الـ API. بدّله بالرابط الحقيقي بعد رفع الباك اند.
abstract final class ApiConfig {
  static const baseUrl = 'https://haganabarana.com/elameed/api';

  static Uri uri(String path, [Map<String, dynamic>? query]) =>
      Uri.parse('$baseUrl$path').replace(
        queryParameters:
            query?.map((key, value) => MapEntry(key, '$value')),
      );
}
