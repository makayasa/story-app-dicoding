part of 'app_pages.dart';

abstract class AppRoutes {
  AppRoutes._();

  static const login = _Paths.login;
  static const register = _Paths.register;
  static const listStory = _Paths.listStory;
}

abstract class _Paths {
  _Paths._();

  static const login = '/login';
  static const register = '/register';
  static const listStory = '/list-story';
}
