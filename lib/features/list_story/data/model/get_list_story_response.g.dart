// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_list_story_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GetListStoryResponse _$GetListStoryResponseFromJson(
  Map<String, dynamic> json,
) => _GetListStoryResponse(
  error: json['error'] as bool,
  message: json['message'] as String,
  listStory: (json['listStory'] as List<dynamic>)
      .map((e) => StoryModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetListStoryResponseToJson(
  _GetListStoryResponse instance,
) => <String, dynamic>{
  'error': instance.error,
  'message': instance.message,
  'listStory': instance.listStory,
};
