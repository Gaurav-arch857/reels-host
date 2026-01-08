import 'package:flutter/material.dart';
import '../../data/reels_data.dart';
import 'video_screen.dart';

class ReelsScreen extends StatefulWidget {
  const ReelsScreen({super.key});

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: _pageController,
      scrollDirection: Axis.vertical,
      pageSnapping: true,
      physics: const PageScrollPhysics(),
      itemCount: reelsData.length,
      itemBuilder: (context, index) {
        final reel = reelsData[index];
        return VideoScreen(key: ValueKey(reel["url"]), reel: reel);
      },
    );
  }
}
