import '../repositories/posts_repository.dart';
import '../entities/post.dart';

class GetPostsUseCase{
    final PostsRepository repository;
    GetPostsUseCase(this.repository);
    Future<List<Post>> call() async {
    return await repository.getPosts();
  }
}