import 'package:flutter/material.dart';
import '../../data/posts_data.dart';
import '../../data/stories_data.dart';
import '../widgets/post_card.dart';
import '../widgets/story_circle.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text("Home", style: TextStyle(color: Colors.black)),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: storiesData.length,
              itemBuilder: (context, index) {
                final story = storiesData[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: StoryCircle(
                    username: story["username"],
                    profilePic: story["profilePic"],
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: postsData.length,
              itemBuilder: (context, index) {
                final post = postsData[index];
                return PostCard(
                  username: post["username"],
                  caption: post["caption"],
                  imageUrl: post["imageUrl"],
                  profilePic: post["profilePic"],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
