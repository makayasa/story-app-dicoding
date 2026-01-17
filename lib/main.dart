import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:story_app_dicoding/core/routes/app_pages.dart';

import 'core/themes/app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppPages.router,
      theme: _buildTheme(),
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
