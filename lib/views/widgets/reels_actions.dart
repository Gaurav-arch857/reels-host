import 'package:flutter/material.dart';
import 'comments_bottom_sheet.dart';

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

  void _openComments(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const CommentsBottomSheet(),
    );
  }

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
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 22),
        IconButton(
          icon: const Icon(
            Icons.mode_comment_outlined,
            color: Colors.white,
            size: 34,
          ),
          onPressed: () => _openComments(context),
        ),
        const SizedBox(height: 22),
        IconButton(
          icon: const Icon(
            Icons.send_outlined,
            color: Colors.white,
            size: 32,
          ),
          onPressed: () {},
        ),
        const SizedBox(height: 22),
        IconButton(
          icon: const Icon(
            Icons.bookmark_border,
            color: Colors.white,
            size: 32,
          ),
          onPressed: () {},
        ),
      ],
    );
  }
}
