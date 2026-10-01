import '../entities/post.dart';

abstract class PostsRepository {
  Future<List<Post>> getPosts();

  Future<Post> addPost(Post post);

  Future<Post> updatePost(Post post);

  Future<void> deletePost(int id);
}
