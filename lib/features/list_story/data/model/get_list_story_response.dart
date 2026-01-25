import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:story_app_dicoding/features/list_story/data/model/story_model.dart';

part 'get_list_story_response.freezed.dart';
part 'get_list_story_response.g.dart';

@freezed
abstract class GetListStoryResponse with _$GetListStoryResponse {
  const factory GetListStoryResponse({
    required bool error,
    required String message,
    required List<StoryModel> listStory,
  }) = _GetListStoryResponse;

  factory GetListStoryResponse.fromJson(Map<String, dynamic> json) => _$GetListStoryResponseFromJson(json);
}
