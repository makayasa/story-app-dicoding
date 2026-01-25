import 'package:story_app_dicoding/features/list_story/domain/entities/story.dart';
import 'package:story_app_dicoding/features/list_story/domain/repositories/list_story_repository.dart';

class ListStoryUsecase {
  ListStoryUsecase(this._repo);
  final ListStoryRepository _repo;

  Future<List<Story>> getListStory() async {
    final listStory = await _repo.getListStory();
    return listStory;
  }
}
