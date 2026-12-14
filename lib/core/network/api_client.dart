import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_exception.dart';

/// عميل HTTP بسيط يوحّد شكل استجابة الباك اند:
/// { "success": bool, "data": ..., "message": string|null }
class ApiClient {
  ApiClient({http.Client? httpClient}) : _http = httpClient ?? http.Client();

  final http.Client _http;

  Future<dynamic> get(Uri uri) async {
    final response = await _http.get(uri).timeout(_timeout);
    return _decode(response);
  }

  Future<dynamic> post(Uri uri, Map<String, dynamic> body) async {
    final response = await _http
        .post(
          uri,
          headers: const {'Content-Type': 'application/json'},
          body: jsonEncode(body),
        )
        .timeout(_timeout);
    return _decode(response);
  }

  /// لبعض نقاط النهاية اللي بتقرأ $_POST مباشرة (form-data) بدل JSON body.
  Future<dynamic> postForm(Uri uri, Map<String, String> fields) async {
    final response = await _http.post(uri, body: fields).timeout(_timeout);
    return _decode(response);
  }

  static const _timeout = Duration(seconds: 15);

  dynamic _decode(http.Response response) {
    late final Map<String, dynamic> json;
    try {
      json = jsonDecode(response.body) as Map<String, dynamic>;
    } on FormatException {
      throw const ApiException('استجابة غير متوقعة من الخادم');
    }

    // يدعم شكلين للاستجابة القادمة من الباك اند:
    // 1) { "success": true/false, "data": ..., "message": ... }
    // 2) { "status": "success"/"error", "data": ..., "message": ... }
    final isSuccess = json['success'] == true || json['status'] == 'success';

    if (!isSuccess) {
      throw ApiException(
        (json['message'] as String?) ?? 'حدث خطأ غير معروف',
      );
    }

    return json['data'];
  }
}
