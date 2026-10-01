import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/injection.dart';
import 'core/theme/app_theme.dart';
import 'features/posts/presentation/cubit/posts_cubit.dart';
import 'features/posts/presentation/pages/posts_page.dart';

void main() {
  initDependencies();

  runApp(
    BlocProvider(
      create: (_) => sl<PostsCubit>()..getPosts(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Posts Management',
      theme: AppTheme.lightTheme,
      home: const PostsPage(),
    );
  }
}
