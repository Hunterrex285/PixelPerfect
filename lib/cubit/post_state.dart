import 'package:pixelperfect/data/models/post_model.dart';

abstract class PostState {}

class PostLoading extends PostState {} // Triggers Shimmer

class PostLoaded extends PostState {
  final List<Post> posts;
  PostLoaded(this.posts);
}

class PostError extends PostState {
  final String message;
  PostError(this.message);
}