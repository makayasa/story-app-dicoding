import 'package:go_router/go_router.dart';
import 'package:story_app_dicoding/core/constant.dart';

import '../../features/auth/view/auth_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = AppRoutes.login;

  static final routes = <RouteBase>[
    GoRoute(
      path: AppRoutes.login,
      name: _Paths.login.replaceFirst('/', ''),
      builder: (context, state) => LoginPage(),
    ),
  ];

  static final router = GoRouter(
    routes: routes,
    initialLocation: initial,
    redirect: (context, state) async {
      logger.d('Redirect');
      return null;
    },
  );
}
