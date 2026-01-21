import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:story_app_dicoding/features/auth/auth.dart';

import '../list_story.dart';

class ListStoryPage extends StatelessWidget {
  const ListStoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ListStoryBloc(),
      child: const ListStoryView(),
    );
  }
}

class ListStoryView extends StatelessWidget {
  const ListStoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ListStoryBloc, ListStoryState>(
      builder: (context, state) {
        return Scaffold(
          floatingActionButton: FloatingActionButton(onPressed: () {
            context.read<AuthBloc>().add(AuthEvent.checkSession());
          }),
        );
      },
    );
  }
}
