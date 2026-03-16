import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class PostShimmer extends StatelessWidget {
  const PostShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[900]!,
      highlightColor: Colors.grey[800]!,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: const CircleAvatar(backgroundColor: Colors.white),
            title: Container(height: 10, width: 100, color: Colors.white),
          ),
          AspectRatio(
            aspectRatio: 1,
            child: Container(color: Colors.white),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Container(height: 10, width: double.infinity, color: Colors.white),
          ),
        ],
      ),
    );
  }
}