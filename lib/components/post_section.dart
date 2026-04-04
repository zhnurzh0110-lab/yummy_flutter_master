import 'package:flutter/material.dart';
import '../models/post.dart';
import 'post_card.dart'; // ✅ make sure this import exists

class PostSection extends StatelessWidget {
  final List<Post> posts;

  const PostSection({
    super.key,
    required this.posts,
  });

  @override
  Widget build(BuildContext context) {
    // ✅ Handle empty list (important)
    if (posts.isEmpty) {
      return const SizedBox();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0), // cleaner spacing
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 16.0, bottom: 8.0),
            child: Text(
              'Friend\'s Activity',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // ✅ Post List
          ListView.separated(
            shrinkWrap: true,
            primary: false,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: posts.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0), // ✅ 
                child: PostCard(post: posts[index]),
              );
            },
            separatorBuilder: (context, index) =>
                const SizedBox(height: 16),
          ),
        ],
      ),
    );
  }
}