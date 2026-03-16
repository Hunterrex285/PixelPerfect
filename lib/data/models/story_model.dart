class Story {
  final String id;
  final String username;
  final String imageUrl;
  final bool isViewed;
  final bool isLive;

  Story({
    required this.id,
    required this.username,
    required this.imageUrl,
    this.isViewed = false,
    this.isLive = false,
  });

  Story copyWith({bool? isViewed}) {
    return Story(
      id: id,
      username: username,
      imageUrl: imageUrl,
      isLive: isLive,
      isViewed: isViewed ?? this.isViewed,
    );
  }
}