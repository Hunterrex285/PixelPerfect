import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pixelperfect/data/models/post_model.dart';
import 'package:pixelperfect/widgets/feed/pinchtozoom.dart';

class PostWidget extends StatefulWidget {
  final Post post;
  const PostWidget({super.key, required this.post});

  @override
  State<PostWidget> createState() => _PostWidgetState();
}

class _PostWidgetState extends State<PostWidget> {
  int _currentImageIndex = 0;
  bool _isLiked = false; 
  bool _isSaved = false;

  void _showUnimplemented(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Feature not implemented yet!'),
        behavior: SnackBarBehavior.floating, 
        duration: const Duration(seconds: 2), 
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final images = [widget.post.imageUrl, widget.post.imageUrl]; 

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: CircleAvatar(
            radius: 16,
            backgroundImage: CachedNetworkImageProvider(widget.post.userProfilePicUrl),
          ),
          title: Text(widget.post.username, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          trailing: const Icon(Icons.more_vert, color: Colors.white),
        ),
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            AspectRatio(
              aspectRatio: 1, 
              child: PageView.builder(
                itemCount: images.length,
                onPageChanged: (index) => setState(() => _currentImageIndex = index),
                itemBuilder: (context, index) => PinchToZoomImage(
                  imageUrl: images[index],
                ),
              ),
            ),
            // Dot Indicator [cite: 13]
            if (images.length > 1)
              Positioned(
                bottom: 12,
                child: Row(
                  children: List.generate(images.length, (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    width: 6, height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentImageIndex == index ? Colors.white : Colors.white54,
                    ),
                  )),
                ),
              ),
          ],
        ),

        Row(
          children: [
            IconButton(
              icon: Icon(_isLiked ? Icons.favorite : Icons.favorite_border, 
                color: _isLiked ? Colors.red : Colors.white),
              onPressed: () => setState(() => _isLiked = !_isLiked), 
            ),
            IconButton(
              icon: const Icon(Icons.chat_bubble_outline, color: Colors.white),
              onPressed: () => _showUnimplemented(context), 
            ),
            IconButton(
              icon: const Icon(Icons.send_outlined, color: Colors.white),
              onPressed: () => _showUnimplemented(context),
            ),
            const Spacer(),
            IconButton(
              icon: Icon(_isSaved ? Icons.bookmark : Icons.bookmark_border, color: Colors.white),
              onPressed: () => setState(() => _isSaved = !_isSaved),
            ),
          ],
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.white),
              children: [
                TextSpan(text: '${widget.post.username} ', style: const TextStyle(fontWeight: FontWeight.bold)),
                TextSpan(text: widget.post.content),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}