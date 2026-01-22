import 'package:flutter/material.dart';

import '../view/login_view.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    // return BlocProvider(
    //   create: (_) => AuthBloc(),
    //   child: const LoginView(),
    // );
    return LoginView();
  }
}
