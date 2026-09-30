import '../repositories/posts_repository.dart';


class DeletePostUseCase{
    final PostsRepository repository;
    DeletePostUseCase(this.repository);
    Future<void> call( int id) async {
    return await repository.deletePost(id);
  }
}