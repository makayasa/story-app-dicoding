import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:story_app_dicoding/core/constant.dart';
import 'package:story_app_dicoding/core/routes/app_pages.dart';
import 'package:story_app_dicoding/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:story_app_dicoding/features/auth/domain/repositories/auth_repository.dart';
import 'package:story_app_dicoding/features/auth/domain/usecases/auth_usecase.dart';
// import 'package:story_app_dicoding/features/auth/presentation/bloc/auth_bloc.dart';

import 'core/themes/app_theme.dart';
import 'features/auth/auth.dart';

void main() async {
  await dotenv.load(fileName: '.env');
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepo = AuthRepositoryImpl();
    final authUsecase = AuthUsecase(authRepo);
    AuthBloc(authUsecase).add(AuthEvent.checkSession());
    return BlocProvider(
      create: (context) => AuthBloc(authUsecase),
      // value: authBloc,
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          state.maybeWhen(
            orElse: () => false,
            unatuhorized: () {
              Fluttertoast.showToast(msg: 'unat');
            },
            authorized: () {
              Fluttertoast.showToast(msg: 'authorized');
            },
          );
        },
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            logger.d('state');
            final gorouter = GoRouter(
              initialLocation: AppPages.initial,
              redirect: (context, routerstate) {
                if (state == AuthState.unatuhorized()) {
                  return AppPages.initial;
                } else if (state == AuthState.authorized()) {
                  return AppRoutes.listStory;
                }
                return null;
              },
              routes: AppPages.routes,
            );
            return MaterialApp.router(
              // routerConfig: AppPages.router,
              routerConfig: gorouter,
              theme: _buildTheme(),
            );
          },
        ),
      ),
    );
  }
}

ThemeData _buildTheme() {
  final baseTheme = AppTheme.lightTheme;
  final textTheme = GoogleFonts.nunitoSansTextTheme(baseTheme.textTheme);
  return baseTheme.copyWith(
    textTheme: textTheme,
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: textTheme.bodyMedium!.copyWith(
        color: baseTheme.colorScheme.secondary,
      ),
      labelStyle: textTheme.bodyMedium!.copyWith(
        color: baseTheme.colorScheme.secondary,
      ),
      border: OutlineInputBorder(
        borderRadius: .circular(10),
      ),
    ),
  );
}
