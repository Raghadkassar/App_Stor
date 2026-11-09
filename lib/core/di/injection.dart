import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/posts/data/datasources/posts_local_data_source_impl.dart';
import '../../features/posts/data/datasources/posts_remote_data_source_impl.dart';
import '../../features/posts/data/repositories/posts_repository_impl.dart';

import '../../features/posts/domain/repositories/posts_repository.dart';
import '../../features/posts/domain/usecases/get_posts.dart';
import '../../features/posts/domain/usecases/add_post.dart';
import '../../features/posts/domain/usecases/update_post.dart';
import '../../features/posts/domain/usecases/delete_post.dart';
import '../../features/posts/presentation/cubit/posts_cubit.dart';
import '../network/dio_factory.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  final sharedPreferences = await SharedPreferences.getInstance();

  sl.registerLazySingleton<SharedPreferences>(
    () => sharedPreferences,
  );

  sl.registerLazySingleton<Dio>(() => DioFactory.create());

  sl.registerLazySingleton<PostsRemoteDataSourceImpl>(
    () => PostsRemoteDataSourceImpl(sl<Dio>()),
  );

  sl.registerLazySingleton<PostsLocalDataSourceImpl>(
    () => PostsLocalDataSourceImpl(sl<SharedPreferences>()),
  );

  sl.registerLazySingleton<PostsRepository>(
    () => PostsRepositoryImpl(
      sl<PostsRemoteDataSourceImpl>(),
      sl<PostsLocalDataSourceImpl>(),
    ),
  );

  sl.registerLazySingleton<GetPostsUseCase>(
    () => GetPostsUseCase(sl<PostsRepository>()),
  );

  sl.registerLazySingleton<AddPostUseCase>(
    () => AddPostUseCase(sl<PostsRepository>()),
  );

  sl.registerLazySingleton<UpdatePostUseCase>(
    () => UpdatePostUseCase(sl<PostsRepository>()),
  );

  sl.registerLazySingleton<DeletePostUseCase>(
    () => DeletePostUseCase(sl<PostsRepository>()),
  );

  sl.registerFactory<PostsCubit>(
    () => PostsCubit(
      sl<GetPostsUseCase>(),
      sl<AddPostUseCase>(),
      sl<UpdatePostUseCase>(),
      sl<DeletePostUseCase>(),
    ),
  );
}