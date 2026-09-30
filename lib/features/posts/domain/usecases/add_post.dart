import '../repositories/posts_repository.dart';
import '../entities/post.dart';

class AddPostUseCase{
    final PostsRepository repository;
    AddPostUseCase(this.repository);
    Future<Post> call(Post post) async {
    return await repository.addPost(post);
  }
}