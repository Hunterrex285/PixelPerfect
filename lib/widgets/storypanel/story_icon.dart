import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pixelperfect/data/models/story_model.dart';

class StoryIcon extends StatelessWidget {
  final Story story;

  const StoryIcon({super.key, required this.story});

  @override
  Widget build(BuildContext context) {
  return Column(
    children: [
      Container(
        padding: const EdgeInsets.all(2.5), 
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: story.isViewed 
              ? null 
              : const LinearGradient(
                  colors: [Color(0xFFFBAA47), Color(0xFFD91A46), Color(0xFFA60F93)],
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                ),
          border: story.isViewed 
              ? Border.all(color: Colors.grey.withAlpha(60), width: 3) 
              : null,
        ),
        child: Container(
          padding: const EdgeInsets.all(3.0), 
          decoration: const BoxDecoration(
            color: Colors.black, 
            shape: BoxShape.circle,
          ),
          child: CircleAvatar(
            radius: 30,
            backgroundColor: Colors.grey[200],
            backgroundImage: CachedNetworkImageProvider(story.imageUrl),
          ),
        ),
      ),
      Text(story.username, style: const TextStyle(
        fontSize: 12,
        color: Colors.white,
      ),),
    ],
  );
}
}


