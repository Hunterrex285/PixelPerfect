import 'package:flutter/material.dart';
import 'package:pixelperfect/data/models/story_model.dart';
import 'package:pixelperfect/widgets/storypanel/story_icon.dart';

class StoryPanel extends StatelessWidget {
  const StoryPanel({super.key});

  List<Story> get dummyStories => [
    Story(
      id: '1',
      username: 'User 1',
      imageUrl:
          'https://picsum.photos/500',
      isViewed: false,
    ),
    Story(
      id: '2',
      username: 'User 2',
      imageUrl:
          'https://picsum.photos/501',
      isViewed: true,
    ),
    Story(
      id: '2',
      username: 'User 2',
      imageUrl:
          'https://picsum.photos/502',
      isViewed: true,
    ),
    Story(
      id: '2',
      username: 'User 2',
      imageUrl:
          'https://picsum.photos/503',
      isViewed: true,
    ),
    Story(
      id: '2',
      username: 'User 2',
      imageUrl:
          'https://picsum.photos/504',
      isViewed: true,
    ),
    Story(
      id: '2',
      username: 'User 2',
      imageUrl:
          'https://picsum.photos/505',
      isViewed: true,
    ),
    Story(
      id: '2',
      username: 'User 2',
      imageUrl:
          'https://picsum.photos/506',
      isViewed: true,
    ),
    Story(
      id: '2',
      username: 'User 2',
      imageUrl:
          'https://picsum.photos/507',
      isViewed: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      height: 100,
      child: ListView.builder(
        itemCount: dummyStories.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: StoryIcon(story: dummyStories[index]),
          );
        },
      ),
    );
  }
}
