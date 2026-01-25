import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:story_app_dicoding/features/list_story/data/repositories/list_story_repository_impl.dart';
import 'package:story_app_dicoding/features/list_story/domain/usecases/list_story_usecase.dart';

import '../../list_story.dart';
import '../view/list_story_view.dart';

class ListStoryPage extends StatelessWidget {
  const ListStoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ListStoryRepositoryImpl authRepository = ListStoryRepositoryImpl();
    final ListStoryUsecase authUsecase = ListStoryUsecase(authRepository);
    return BlocProvider(
      create: (_) => ListStoryBloc(authUsecase),
      child: const ListStoryView(),
    );
  }
}
