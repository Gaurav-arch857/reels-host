import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final String username;
  final String caption;
  final String imageUrl;
  final String profilePic;

  const PostCard({
    super.key,
    required this.username,
    required this.caption,
    required this.imageUrl,
    required this.profilePic,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(profilePic),
              ),
              const SizedBox(width: 8),
              Text(
                username,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              const Icon(Icons.more_vert, color: Colors.white),
            ],
          ),
        ),
        AspectRatio(
          aspectRatio: 4 / 5,
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: const [
              Icon(Icons.favorite_border, size: 26, color: Colors.white),
              SizedBox(width: 16),
              Icon(Icons.mode_comment_outlined, size: 24, color: Colors.white),
              SizedBox(width: 16),
              Icon(Icons.send_outlined, size: 24, color: Colors.white),
              Spacer(),
              Icon(Icons.bookmark_border, size: 26, color: Colors.white),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 14),
              children: [
                TextSpan(
                  text: username,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const TextSpan(text: " "),
                TextSpan(
                  text: caption,
                  style: const TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
