import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:story_app_dicoding/core/constant.dart';
import 'package:story_app_dicoding/features/auth/presentation/page/register_page.dart';

import '../../features/auth/auth.dart';
import '../../features/list_story/presentation/view/view.dart';

part 'app_routes.dart';

class AppPages {
  AuthState state;
  AppPages._({required this.state});

  static const initial = AppRoutes.login;

  static final routes = <RouteBase>[
    GoRoute(
      path: AppRoutes.login,
      name: _Paths.login.replaceFirst('/', ''),
      builder: (context, state) => LoginPage(),
      routes: [
        GoRoute(
          path: AppRoutes.register,
          name: _Paths.register.replaceFirst('/', ''),
          builder: (context, state) => RegisterPage(),
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.listStory,
      name: _Paths.listStory.replaceFirst('/', ''),
      builder: (context, state) => ListStoryPage(),
    ),
  ];

  static final router = GoRouter(
    routes: routes,
    initialLocation: initial,
    // redirect: (context, state) async {
    //   // logger.d('Redirect');
    //   final state = context.read<AuthBloc>().state;
    //   logger.d('redirect $state');
    //   return null;
    // },
  );
}
