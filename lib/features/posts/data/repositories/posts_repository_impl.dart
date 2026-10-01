import '../../domain/entities/post.dart';
import '../../domain/repositories/posts_repository.dart';
import '../datasources/posts_remote_data_source.dart';
import '../models/post_model.dart';

class PostsRepositoryImpl implements PostsRepository {
  final PostsRemoteDataSource remoteDataSource;
  PostsRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Post>> getPosts() async {
    return await remoteDataSource.getPosts();
  }

  @override
  Future<Post> addPost(Post post) async {
    final postModel = PostModel(
      id: post.id,
      userId: post.userId,
      title: post.title,
      body: post.body,
    );
    return await remoteDataSource.addPost(postModel);
  }

  @override
  Future<Post> updatePost(Post post) async {
    final postModel = PostModel(
      id: post.id,
      userId: post.userId,
      title: post.title,
      body: post.body,
    );
    return await remoteDataSource.updatePost(postModel);
  }

  @override
  Future<void> deletePost(int id) async {
    return await remoteDataSource.deletePost(id);
  }
}
