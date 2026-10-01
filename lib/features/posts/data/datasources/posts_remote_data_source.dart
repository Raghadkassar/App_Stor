import '../models/post_model.dart';

abstract class PostsRemoteDataSource {
  Future<List<PostModel>> getPosts();

  Future<PostModel> addPost(PostModel post);

  Future<PostModel> updatePost(PostModel post);

  Future<void> deletePost(int id);
}
