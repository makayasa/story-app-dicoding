import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_story_event.dart';
part 'list_story_state.dart';
part '../../../list_story/bloc/list_story_bloc.freezed.dart';

class ListStoryBloc extends Bloc<ListStoryEvent, ListStoryState> {
  ListStoryBloc() : super(const ListStoryState.initial()) {
    on<ListStoryEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
