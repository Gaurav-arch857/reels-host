import 'package:flutter/material.dart';

class ReelsActions extends StatelessWidget {
  final int likes;
  final bool liked;
  final VoidCallback onLikeTap;

  const ReelsActions({
    super.key,
    required this.likes,
    required this.liked,
    required this.onLikeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        IconButton(
          icon: Icon(
            liked ? Icons.favorite : Icons.favorite_border,
            color: liked ? Colors.red : Colors.white,
            size: 36,
          ),
          onPressed: onLikeTap,
        ),
        Text(
          "$likes",
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
        const SizedBox(height: 25),
        const Icon(Icons.comment, color: Colors.white, size: 36),
        const SizedBox(height: 25),
        const Icon(Icons.share, color: Colors.white, size: 36),
      ],
    );
  }
}
