import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:story_app_dicoding/core/constant.dart';
import 'package:story_app_dicoding/core/network/dio_client.dart';
import 'package:story_app_dicoding/features/auth/data/repositories/model/login_response.dart';
import 'package:story_app_dicoding/features/auth/data/repositories/model/user_model.dart';
import 'package:story_app_dicoding/features/auth/domain/entities/user.dart';
import 'package:story_app_dicoding/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final _dio = DioClient();
  final storage = FlutterSecureStorage();
  @override
  Future<User> login({required String email, required String password}) async {
    try {
      final res = await _dio.post(
        '$base_url/login',
        body: {
          'email': email,
          'password': password,
        },
      );
      final resModel = LoginResponse.fromJson(res.data);
      final user = resModel.loginResult;
      await storage.write(key: 'user', value: jsonEncode(user.toJson()));
      await checkSession();
      return user.toEntity();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }
  
  @override
  Future<User?> checkSession() async {
    final decode = await storage.read(key: 'user');
    if (decode == null) {
      return null;
    }
    final userModel = UserModel.fromJson(jsonDecode(decode));
    return userModel.toEntity();
  }
}
