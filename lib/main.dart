import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:story_app_dicoding/core/constant.dart';
import 'package:story_app_dicoding/core/network/auth_interceptor.dart';
import 'package:story_app_dicoding/core/network/dio_client.dart';
import 'package:story_app_dicoding/core/routes/app_pages.dart';
import 'package:story_app_dicoding/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:story_app_dicoding/features/auth/domain/usecases/auth_usecase.dart';
import 'package:story_app_dicoding/features/auth/presentation/bloc/stream_to_listenable.dart';
// import 'package:story_app_dicoding/features/auth/presentation/bloc/auth_bloc.dart';

import 'core/themes/app_theme.dart';
import 'features/auth/auth.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  final dioClient = DioClient();
  final dio = dioClient.dio;
  final storage = FlutterSecureStorage();
  final authRepo = AuthRepositoryImpl(dioClient: dioClient, storage: storage);
  dio.interceptors.add(AuthInterceptor(authRepo));
  final authUsecase = AuthUsecase(authRepo);
  final authBloc = AuthBloc(authUsecase)..add(AuthEvent.checkSession());
  final gorouter = GoRouter(
    initialLocation: AppPages.initial,
    refreshListenable: StreamToListenable(authBloc.stream),
    redirect: (context, routerstate) {
      final bloc = context.read<AuthBloc>();
      final state = bloc.state;
      if (state == AuthState.unatuhorized()) {
        return AppPages.initial;
      } else if (state == AuthState.authorized()) {
        return AppRoutes.listStory;
      }
      return null;
    },
    routes: AppPages.routes,
  );
  
  runApp(
    MainApp(
      authBloc: authBloc,
      routerConfig: gorouter,
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key, required this.authBloc, required this.routerConfig});
  final AuthBloc authBloc;
  final GoRouter routerConfig;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: authBloc,
      child: MaterialApp.router(
        routerConfig: routerConfig,
        theme: _buildTheme(),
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
