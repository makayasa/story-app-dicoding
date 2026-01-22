import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:story_app_dicoding/core/constant.dart';
import 'package:story_app_dicoding/core/routes/app_pages.dart';

import '../bloc/auth_bloc.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colorScheme = theme.colorScheme;

    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return Scaffold(
          resizeToAvoidBottomInset: false,
          body: FormBuilder(
            key: _formKey,
            child: Padding(
              padding: .symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  const SizedBox(height: 100),
                  Align(
                    alignment: .center,
                    child: Icon(
                      Icons.account_circle_outlined,
                      size: 150,
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Monogastory',
                    style: textTheme.headlineLarge,
                  ),

                  Text(
                    'Here is where all the story gather around',
                    style: textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 25),
                  FormBuilderTextField(
                    name: 'email',
                    decoration: InputDecoration(
                      labelText: 'Email',
                    ),
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(),
                      FormBuilderValidators.email(),
                    ]),
                  ),
                  const SizedBox(height: 10),
                  FormBuilderTextField(
                    name: 'password',
                    decoration: InputDecoration(
                      labelText: 'Password',
                    ),
                    obscureText: true,
                    validator: FormBuilderValidators.required(),
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () {
                      // logger.d('to register');
                      context.push('/login'+AppRoutes.register);
                    },
                    child: Container(
                      margin: .only(left: 10),
                      child: Text(
                        'Buat akun',
                        style: textTheme.titleSmall!.copyWith(
                          color: colorScheme.tertiary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),
                  Align(
                    alignment: .center,
                    child: ElevatedButton(
                      child: Text(
                        'Sign In',
                        style: textTheme.bodyLarge,
                      ),
                      onPressed: () {
                        // context.read<AuthBloc>().add(AuthEvent.checkSession());
                        // return;
                        if (_formKey.currentState!.saveAndValidate()) {
                          // logger.d('login');
                          final email = _formKey.currentState!.value['email'];
                          final password =
                              _formKey.currentState!.value['password'];
                          context.read<AuthBloc>().add(
                            AuthEvent.login(email: email, password: password),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
