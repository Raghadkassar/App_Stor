import 'package:dio/dio.dart';

import '../../features/posts/data/datasources/posts_remote_data_source_impl.dart';
import '../../features/posts/data/repositories/posts_repository_impl.dart';

import '../../features/posts/domain/repositories/posts_repository.dart';
import '../../features/posts/domain/usecases/get_posts.dart';
import '../../features/posts/domain/usecases/add_post.dart';
import '../../features/posts/domain/usecases/update_post.dart';
import '../../features/posts/domain/usecases/delete_post.dart';

import '../../features/posts/presentation/cubit/posts_cubit.dart';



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