import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/post_model.dart';
import 'posts_local_data_source.dart';

class PostsLocalDataSourceImpl implements PostsLocalDataSource {
  final SharedPreferences sharedPreferences;

  PostsLocalDataSourceImpl(this.sharedPreferences);

  static const String cachedPostsKey = 'CACHED_POSTS';

  @override
  Future<List<PostModel>> getCachedPosts() async {
    final jsonString = sharedPreferences.getString(cachedPostsKey);

    if (jsonString == null) {
      return [];
    }

    final List<dynamic> jsonList = jsonDecode(jsonString);

    return jsonList
        .map((json) => PostModel.fromJson(json))
        .toList();
  }

  @override
  Future<void> cachePosts(List<PostModel> posts) async {
    final jsonString = jsonEncode(
      posts.map((post) => post.toJson()).toList(),
    );

    await sharedPreferences.setString(
      cachedPostsKey,
      jsonString,
    );
  }
}
