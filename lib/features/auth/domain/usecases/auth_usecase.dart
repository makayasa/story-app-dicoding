import 'package:story_app_dicoding/features/auth/domain/entities/user.dart';
import 'package:story_app_dicoding/features/auth/domain/repositories/auth_repository.dart';

class AuthUsecase {
  AuthUsecase(this.repo);
  final AuthRepository repo;

  Future<User> login({required String email, required String password}) async {
    final user = await repo.login(email: email, password: password);
    return user;
  }

  Future<void> logout() async {
    await repo.logout();
  }

  Future<User?> checkSession() async {
    final user = await repo.checkSession();
    return user;
  }
}
