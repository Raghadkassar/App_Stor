import '../repositories/posts_repository.dart';
import '../entities/post.dart';

class UpdatePostUseCase{
    final PostsRepository repository;
    UpdatePostUseCase(this.repository);
    Future<Post> call(Post post) async {
    return await repository.updatePost(post);
  }
}