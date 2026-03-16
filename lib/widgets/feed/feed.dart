import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pixelperfect/cubit/post_cubit.dart';
import 'package:pixelperfect/cubit/post_state.dart';
import 'package:pixelperfect/widgets/feed/post.dart';
import 'package:pixelperfect/widgets/shimmer.dart';

class FeedSliver extends StatelessWidget {
  const FeedSliver({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PostCubit, PostState>(
      builder: (context, state) {
        if (state is PostLoading) {
          return SliverList(
            key: const ValueKey('shimmer_list'),
            delegate: SliverChildBuilderDelegate(
              (context, index) => const PostShimmer(),
              childCount: 4,
            ),
          );
        }

        if (state is PostLoaded) {
          if (state.posts.isEmpty) {
            return const SliverFillRemaining(
              child: Center(
                child: Text(
                  'No posts yet',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            );
          }

          return SliverList(
            key: const ValueKey('post_list'),
            delegate: SliverChildBuilderDelegate(
              (context, index) => PostWidget(post: state.posts[index]),
              childCount: state.posts.length,
            ),
          );
        }

        if (state is PostError) {
          return SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.wifi_off, color: Colors.grey, size: 48),
                  const SizedBox(height: 12),
                  Text(
                    state.message,
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () => context.read<PostCubit>().loadPosts(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        return const SliverToBoxAdapter(child: SizedBox.shrink());
      },
    );
  }
}