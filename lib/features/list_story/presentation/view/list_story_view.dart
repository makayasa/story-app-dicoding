import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:story_app_dicoding/core/constant.dart';

import '../../../auth/auth.dart';
import '../../list_story.dart';

class ListStoryView extends StatefulWidget {
  const ListStoryView({super.key});

  @override
  State<ListStoryView> createState() => _ListStoryViewState();
}

class _ListStoryViewState extends State<ListStoryView> {
  @override
  void initState() {
    logger.w('hit initstate liststory');
    context.read<ListStoryBloc>().add(ListStoryEvent.fetchStory());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    return BlocBuilder<ListStoryBloc, ListStoryState>(
      builder: (context, state) {
        return Scaffold(
          floatingActionButton: FloatingActionButton(
            child: Icon(Icons.add),
            onPressed: () {
              context.read<AuthBloc>().add(AuthEvent.logout());
            },
          ),
          appBar: AppBar(
            title: Text('Story'),
            titleTextStyle: textTheme.headlineMedium,
          ),
          body: state.maybeWhen(
            loading: () => Center(
              child: CircularProgressIndicator(),
            ),
            success: () => ListView.separated(
              padding: .symmetric(horizontal: 25, vertical: 10),
              itemCount: context.read<ListStoryBloc>().listStory.length,
              separatorBuilder: (context, index) {
                return const SizedBox(height: 10);
              },
              itemBuilder: (context, index) {
                final story = context.read<ListStoryBloc>().listStory[index];
                return Container(
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHigh,
                    borderRadius: .vertical(bottom: .circular(10)),
                  ),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Container(
                        width: double.infinity,
                        child: CachedNetworkImage(
                          height: 250,
                          imageUrl: story.photoUrl,
                          fit: .cover,
                        ),
                      ),
                      Padding(
                        padding: .symmetric(horizontal: 10),
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            const SizedBox(height: 5),
                            Text(
                              story.name,
                              style: textTheme.titleMedium,
                            ),
                            Text(
                              story.description,
                              style: textTheme.bodySmall,
                              maxLines: 5,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                );
              },
            ),
            orElse: () => SizedBox(),
          ),
        );
      },
    );
  }
}
