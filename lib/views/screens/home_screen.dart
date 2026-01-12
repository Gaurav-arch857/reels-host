import 'dart:ui';
import 'package:flutter/material.dart';
import '../../data/posts_data.dart';
import '../widgets/post_card.dart';
import '../widgets/ambient_post_wrapper.dart';
import '../widgets/story_overlay.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool storiesOpen = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          AbsorbPointer(
            absorbing: storiesOpen,
            child: Column(
              children: [
                const SizedBox(height: 90),
                Expanded(
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: postsData.length,
                    itemBuilder: (context, index) {
                      final post = postsData[index];
                      return AmbientPostWrapper(
                        imageUrl: post["imageUrl"],
                        child: PostCard(
                          username: post["username"],
                          caption: post["caption"],
                          imageUrl: post["imageUrl"],
                          profilePic: post["profilePic"],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          const Positioned(
            top: 40,
            left: 16,
            child: Text(
              "Home",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          Positioned(
            top: 34,
            right: 16,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  storiesOpen = true;
                });
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.12),
                ),
                child: const Icon(
                  Icons.auto_stories_outlined,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
          ),

          if (storiesOpen)
            IgnorePointer(
              ignoring: true,
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                child: Container(
                  color: Colors.black.withOpacity(0.35),
                ),
              ),
            ),

          if (storiesOpen)
            StoryOverlay(
              onClose: () {
                setState(() {
                  storiesOpen = false;
                });
              },
            ),
        ],
      ),
    );
  }
}
