import '../entities/story.dart';

abstract class ListStoryRepository {
  Future<List<Story>> getListStory();
}
