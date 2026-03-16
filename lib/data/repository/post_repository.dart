import 'package:pixelperfect/data/models/post_model.dart';

class PostRepository {
  final List<Post> _mockPosts = [
    Post(username: 'saumyal', userProfilePicUrl: 'https://picsum.photos/600', imageUrl: 'https://picsum.photos/600', content: 'Pixel perfect!'),
    Post(username: 'flutter_dev', userProfilePicUrl: 'https://picsum.photos/601', imageUrl: 'https://picsum.photos/601', content: 'BLoC is powerful.'),
    Post(username: 'dart_lang', userProfilePicUrl: 'https://picsum.photos/602', imageUrl: 'https://picsum.photos/602', content: 'Null safety is a game-changer.'),
    Post(username: 'testcase', userProfilePicUrl: 'https://picsum.photos/603', content: 'This is a test case.', imageUrl: 'https://picsum.photos/603')
  ];

  Future<List<Post>> fetchPosts() async {
    await Future.delayed(const Duration(milliseconds: 1500));
    return List.from(_mockPosts);
  }

  Future<void> toggleLike(String postId) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }
}