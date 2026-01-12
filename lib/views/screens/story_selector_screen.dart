import 'package:flutter/material.dart';
import '../../data/posts_data.dart';
import '../widgets/story_circle.dart';
import 'story_view_screen.dart';

class StorySelectorScreen extends StatelessWidget {
  const StorySelectorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black,
      child: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 24),
          itemCount: postsData.length,
          separatorBuilder: (_, __) => const SizedBox(height: 24),
          itemBuilder: (context, index) {
            final post = postsData[index];

            return Center(
              child: StoryCircle(
                username: post["username"],
                profilePic: post["profilePic"],
                onTap: () {
                  Navigator.pop(context);
                  Navigator.of(context).push(
                    PageRouteBuilder(
                      opaque: false,
                      pageBuilder: (_, __, ___) {
                        return StoryViewScreen(
                          stories: postsData,
                          initialIndex: index,
                        );
                      },
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
