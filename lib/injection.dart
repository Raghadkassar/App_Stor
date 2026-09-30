import 'package:dio/dio.dart';
import 'data/datasources/posts_remote_data_source_impl.dart';
import 'data/repositories/posts_repository_impl.dart';

import 'domain/repositories/posts_repository.dart';
import 'domain/usecases/get_posts.dart';
import 'domain/usecases/add_post.dart';
import 'domain/usecases/update_post.dart';
import 'domain/usecases/delete_post.dart';

import 'presentation/cubit/posts_cubit.dart';


PostsCubit createPostsCubit() {
     final dio=Dio();
       final remoteDataSource = PostsRemoteDataSourceImpl(dio);
        
        
      final PostsRepository repository =
      PostsRepositoryImpl(remoteDataSource);
       final getPostsUseCase = GetPostsUseCase(repository);
       final addPostUseCase = AddPostUseCase(repository);
       final updatePostUseCase = UpdatePostUseCase(repository);
       final deletePostUseCase = DeletePostUseCase(repository);
       final postsCubit = PostsCubit(
        getPostsUseCase,
        addPostUseCase,
        updatePostUseCase,
        deletePostUseCase,
       );
         return postsCubit;

 }