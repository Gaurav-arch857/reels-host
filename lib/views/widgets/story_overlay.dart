import 'package:flutter/material.dart';
import '../../data/posts_data.dart';
import 'story_circle.dart';
import '../screens/story_view_screen.dart';

class StoryOverlay extends StatelessWidget {
  final VoidCallback onClose;

  const StoryOverlay({
    super.key,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Align(
        alignment: Alignment.centerRight,
        child: SizedBox(
          width: 80,
          child: ListView.builder(
            padding: const EdgeInsets.only(
              top: 24,
              bottom: 120,
              right: 14,
            ),
            itemCount: postsData.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: GestureDetector(
                    onTap: onClose,
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.15),
                      ),
                      child: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                );
              }

              final story = postsData[index - 1];
              final drift = index.isEven ? 0.0 : -6.0;

              return Transform.translate(
                offset: Offset(drift, 0),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        PageRouteBuilder(
                          opaque: false,
                          pageBuilder: (_, __, ___) {
                            return StoryViewScreen(
                              stories: postsData,
                              initialIndex: index - 1,
                            );
                          },
                        ),
                      );
                    },
                    child: Transform.scale(
                      scale: 0.8,
                      child: StoryCircle(
                        username: story["username"],
                        profilePic: story["profilePic"],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
