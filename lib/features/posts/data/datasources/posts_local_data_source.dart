import '../models/post_model.dart';

abstract class PostsLocalDataSource {
  Future<List<PostModel>> getCachedPosts();

  Future<void> cachePosts(List<PostModel> posts);
}