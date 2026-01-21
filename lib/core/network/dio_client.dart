import 'package:dio/dio.dart';
import 'package:story_app_dicoding/core/constant.dart';

class DioClient {
  DioClient._();

  static final DioClient _instance = DioClient._();

  factory DioClient() => _instance;

  final Dio _dio = Dio();

  Future<Response> get(
    String path, {
    Map<String, dynamic>? param,
  }) async {
    try {
      final token =
          'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiJ1c2VyLWhwRzRKSlRrN0tCdjRWdnAiLCJpYXQiOjE3Njg2NDE0OTF9.BHv3nWyEOKMsLwJhZqDnGm8_4CcEAih8H-nFG1na2-A';
      final res = _dio.get(
        path,
        queryParameters: param,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      return res;
    } on DioException catch (e) {
      logger.e('get error', error: e);
      rethrow;
    }
  }

  Future<Response> post(String path, {Map<String, dynamic>? body}) async {
    try {
      final token =
          'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiJ1c2VyLWhwRzRKSlRrN0tCdjRWdnAiLCJpYXQiOjE3Njg2NDE0OTF9.BHv3nWyEOKMsLwJhZqDnGm8_4CcEAih8H-nFG1na2-A';
      final res = _dio.post(
        path,
        data: body,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      return res;
    } on DioException catch (e) {
      logger.e('get error', error: e);
      rethrow;
    }
  }
}
