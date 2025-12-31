import 'package:flutter/material.dart';

class StoryCircle extends StatelessWidget {
  final String username;
  final String profilePic;

  const StoryCircle({
    super.key,
    required this.username,
    required this.profilePic,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 65,
          height: 65,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.pinkAccent, width: 2),
          ),
          child: ClipOval(child: Image.network(profilePic, fit: BoxFit.cover)),
        ),
        const SizedBox(height: 5),
        Text(
          username,
          style: const TextStyle(fontSize: 12),
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
