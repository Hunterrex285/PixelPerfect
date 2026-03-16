class Post {
  final String username;
  final String userProfilePicUrl;
  final String content;
  final String imageUrl;

  Post({
    required this.username,
    required this.userProfilePicUrl,
    required this.content,
    required this.imageUrl,
  });


  Post copyWith({
    String? username,
    String? userProfilePicUrl,
    String? content,
    String? imageUrl, required bool isLiked,
  }) {
    return Post(
      username: username ?? this.username,
      userProfilePicUrl: userProfilePicUrl ?? this.userProfilePicUrl,
      content: content ?? this.content,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}