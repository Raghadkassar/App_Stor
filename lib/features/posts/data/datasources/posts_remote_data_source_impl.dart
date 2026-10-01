import 'package:dio/dio.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/failures.dart';
import '../models/post_model.dart';
import 'posts_remote_data_source.dart';

class PostsRemoteDataSourceImpl implements PostsRemoteDataSource {
  final Dio dio;

  PostsRemoteDataSourceImpl(this.dio);

 @override
Future<List<PostModel>> getPosts() async {
  try {
    

    final response = await dio.get(
      ApiConstants.posts,
    );

    return (response.data as List)
        .map((json) => PostModel.fromJson(json))
        .toList();
  } on DioException catch (e) {
    throw handleDioException(e);
  }
}

  @override
  Future<PostModel> addPost(PostModel post) async {
    try {
      final response = await dio.post(
        ApiConstants.posts,
        data: post.toJson(),
      );

      return PostModel.fromJson(response.data);
    } on DioException catch (e) {
      throw handleDioException(e);
    }
  }

  @override
  Future<PostModel> updatePost(PostModel post) async {
    try {
      final response = await dio.put(
        '${ApiConstants.posts}/${post.id}',
        data: post.toJson(),
      );

      return PostModel.fromJson(response.data);
    } on DioException catch (e) {
      throw handleDioException(e);
    }
  }

  @override
  Future<void> deletePost(int id) async {
    try {
      await dio.delete(
        '${ApiConstants.posts}/$id',
      );
    } on DioException catch (e) {
      throw handleDioException(e);
    }
  }
}