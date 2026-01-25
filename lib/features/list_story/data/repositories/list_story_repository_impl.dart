import 'package:story_app_dicoding/core/constant.dart';
import 'package:story_app_dicoding/core/network/dio_client.dart';
import 'package:story_app_dicoding/features/list_story/data/model/get_list_story_response.dart';
import 'package:story_app_dicoding/features/list_story/domain/entities/story.dart';
import 'package:story_app_dicoding/features/list_story/domain/repositories/list_story_repository.dart';

class ListStoryRepositoryImpl implements ListStoryRepository {
  final _dio = DioClient();
  @override
  Future<List<Story>> getListStory() async {
    try {
      logger.w('hit');
      final res = await _dio.get(
        '$base_url/stories',
        param: {
          'page': 1,
          'size': 15,
        },
      );
      final resModel = GetListStoryResponse.fromJson(res.data);
      final listStoryModel = resModel.listStory;
      final listStory = <Story>[];
      for (var storyModel in listStoryModel) {
        listStory.add(storyModel.toEntity());
      }
      return listStory;
    } catch (e) {
      rethrow;
    }
  }
}
