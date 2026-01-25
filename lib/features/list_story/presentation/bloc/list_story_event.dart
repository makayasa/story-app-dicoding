part of 'list_story_bloc.dart';

@freezed
class ListStoryEvent with _$ListStoryEvent {
  const factory ListStoryEvent.started() = _Started;
  const factory ListStoryEvent.fetchStory() = _FetchStory;
}
