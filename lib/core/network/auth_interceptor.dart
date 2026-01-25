import 'package:dio/dio.dart';
import 'package:story_app_dicoding/features/auth/domain/repositories/auth_repository.dart';

class AuthInterceptor extends Interceptor {
  final AuthRepository authRepo;
  AuthInterceptor(this.authRepo);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final user = await authRepo.checkSession();
    if (user != null) {
      final token = user.token;
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}
