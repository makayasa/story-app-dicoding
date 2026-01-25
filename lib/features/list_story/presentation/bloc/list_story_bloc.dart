import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:story_app_dicoding/features/list_story/domain/entities/story.dart';
import 'package:story_app_dicoding/features/list_story/domain/usecases/list_story_usecase.dart';

part 'list_story_bloc.freezed.dart';
part 'list_story_event.dart';
part 'list_story_state.dart';

class ListStoryBloc extends Bloc<ListStoryEvent, ListStoryState> {
  final ListStoryUsecase _listStoryUsecase;
  final listStory = <Story>[];

  ListStoryBloc(this._listStoryUsecase) : super(const ListStoryState.initial()) {
    on<ListStoryEvent>((event, emit) {});
    on<_FetchStory>(
      (event, emit) => _fetchStory(emit),
    );
  }

  void _fetchStory(Emitter emit) async {
    emit(ListStoryState.loading());
    final res = await _listStoryUsecase.getListStory();
    listStory.addAll(res);
    emit(ListStoryState.success());
  }
}
