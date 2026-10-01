import 'package:go_router/go_router.dart';

import '../../features/posts/domain/entities/post.dart';
import '../../features/posts/presentation/pages/add_post_page.dart';
import '../../features/posts/presentation/pages/edit_post_page.dart';
import '../../features/posts/presentation/pages/posts_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/posts',
  routes: [
    GoRoute(
      path: '/posts',
      builder: (context, state) => const PostsPage(),
    ),
    GoRoute(
      path: '/add-post',
      builder: (context, state) => const AddPostPage(),
    ),
    GoRoute(
      path: '/edit-post',
      builder: (context, state) {
        final post = state.extra as Post;

        return EditPostPage(post: post);
      },
    ),
  ],
);
