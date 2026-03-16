import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pixelperfect/cubit/post_cubit.dart';
import 'package:pixelperfect/data/repository/post_repository.dart';
import 'package:pixelperfect/presentation/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostCubit(PostRepository())..loadPosts(),
      child: MaterialApp(
        title: 'PixelPerfect',
        home: const HomeScreen(),
      ),
    );
  }
}