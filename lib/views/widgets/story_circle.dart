import 'package:flutter/material.dart';

class StoryCircle extends StatelessWidget {
  final String username;
  final String profilePic;
  final VoidCallback? onTap;

  const StoryCircle({
    super.key,
    required this.username,
    required this.profilePic,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 65,
            height: 65,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.pinkAccent,
                width: 2,
              ),
            ),
            child: ClipOval(
              child: Image.network(
                profilePic,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            username,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.white70,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
