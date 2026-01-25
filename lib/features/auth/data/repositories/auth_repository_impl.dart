import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:story_app_dicoding/core/constant.dart';
import 'package:story_app_dicoding/core/network/dio_client.dart';
import 'package:story_app_dicoding/features/auth/data/model/login_response.dart';
import 'package:story_app_dicoding/features/auth/data/model/user_model.dart';
import 'package:story_app_dicoding/features/auth/domain/entities/user.dart';
import 'package:story_app_dicoding/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  // final _dio = DioClient();
  // final storage = FlutterSecureStorage();

  final DioClient dioClient;
  final FlutterSecureStorage storage;

  AuthRepositoryImpl({required this.dioClient, required this.storage});
  @override
  Future<User> login({required String email, required String password}) async {
    try {
      final res = await dioClient.post(
        '$base_url/login',
        body: {
          'email': email,
          'password': password,
        },
      );
      final resModel = LoginResponse.fromJson(res.data);
      final user = resModel.loginResult;
      await storage.write(key: 'user', value: jsonEncode(user.toJson()));
      return user.toEntity();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    await storage.delete(key: 'user');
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
