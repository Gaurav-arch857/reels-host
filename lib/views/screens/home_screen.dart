import 'package:flutter/material.dart';
import '../../data/posts_data.dart';
import '../widgets/post_card.dart';
import '../widgets/ambient_post_wrapper.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Column(
            children: [
              const SizedBox(height: 90),
              Expanded(
                child: ListView.builder(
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

          
          Positioned(
            top: 40,
            left: 16,
            child: const Text(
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
                
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.cyanAccent.withOpacity(0.35),
                      blurRadius: 14,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.auto_stories_outlined,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
