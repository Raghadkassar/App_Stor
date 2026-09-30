import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_posts.dart';
import 'posts_state.dart';
import '../../domain/entities/post.dart';
import '../../domain/usecases/add_post.dart';
import '../../domain/usecases/update_post.dart';
import '../../domain/usecases/delete_post.dart';


class PostsCubit extends Cubit<PostsState> {
  final GetPostsUseCase getPostsUseCase;
  final AddPostUseCase addPostUseCase;
  final UpdatePostUseCase updatePostUseCase;
  final DeletePostUseCase deletePostUseCase;


 PostsCubit(
    this.getPostsUseCase,
    this.addPostUseCase,
    this.updatePostUseCase,
    this.deletePostUseCase,
  ) : super(PostsInitial());

  
  Future<void> getPosts() async{
    emit(PostsLoading());
    try{
        final posts  =await getPostsUseCase();
        emit(PostsLoaded(posts));
    } catch(e){
              emit(PostsError(e.toString()));

    }
  }

  Future<void> addPost(Post post) async {
    try {
      final newPost = await addPostUseCase(post);

      if (state is PostsLoaded) {
        final currentPosts = (state as PostsLoaded).posts;

        emit(
          PostsLoaded([
            ...currentPosts,
            newPost,
          ]),
        );
      }
    } catch (e) {
      emit(PostsError(e.toString()));
    }
  }

  Future<void> updatePost(Post post) async {
    try {
      final updatedPost = await updatePostUseCase(post);

      if (state is PostsLoaded) {
        final currentPosts = (state as PostsLoaded).posts;

        final updatedPosts = currentPosts.map((item) {
          if (item.id == updatedPost.id) {
            return updatedPost;
          }
          return item;
        }).toList();

        emit(PostsLoaded(updatedPosts));
      }
    } catch (e) {
      emit(PostsError(e.toString()));
    }
  }

  Future<void> deletePost(int id) async {
    try {
      await deletePostUseCase(id);

      if (state is PostsLoaded) {
        final currentPosts = (state as PostsLoaded).posts;

        final updatedPosts = currentPosts
            .where((post) => post.id != id)
            .toList();

        emit(PostsLoaded(updatedPosts));
      }
    } catch (e) {
      emit(PostsError(e.toString()));
    }
  }
}