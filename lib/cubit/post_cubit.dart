import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pixelperfect/data/repository/post_repository.dart';
import 'post_state.dart';

class PostCubit extends Cubit<PostState> {
  final PostRepository repository;

  PostCubit(this.repository) : super(PostLoading());

  Future<void> loadPosts() async {
    emit(PostLoading());
    try {
      final posts = await repository.fetchPosts();
      emit(PostLoaded(posts));
    } catch (e) {
      emit(PostError("Could not load feed"));
    }
  }


}