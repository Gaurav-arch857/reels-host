import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../data/reels_data.dart';
import 'video_screen.dart';

class ReelsScreen extends StatefulWidget {
  final int initialIndex;

  const ReelsScreen({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  late final PageController _pageController;
  final Map<int, VideoPlayerController> _controllers = {};
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: _currentIndex);

    _initController(_currentIndex);
    _initController(_currentIndex + 1);
  }

  Future<void> _initController(int index) async {
    if (index < 0 || index >= reelsData.length) return;
    if (_controllers.containsKey(index)) return;

    final url = reelsData[index]["url"] as String;
    final controller = VideoPlayerController.networkUrl(
      Uri.parse(url),
    );

    await controller.initialize();
    controller.setLooping(true);
    controller.setVolume(1.0);

    _controllers[index] = controller;

    if (index == _currentIndex) {
      controller.play();
    }

    setState(() {});
  }

  void _onPageChanged(int index) {
    _controllers[_currentIndex]?.pause();

    _currentIndex = index;
    _controllers[_currentIndex]?.play();

    _initController(index + 1);
    _initController(index - 1);

    final keysToRemove = _controllers.keys.where(
      (i) => (i - index).abs() > 1,
    );

    for (final i in keysToRemove.toList()) {
      _controllers[i]?.dispose();
      _controllers.remove(i);
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: _pageController,
      scrollDirection: Axis.vertical,
      onPageChanged: _onPageChanged,
      itemCount: reelsData.length,
      itemBuilder: (context, index) {
        final controller = _controllers[index];

        if (controller == null) {
          return const Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: CircularProgressIndicator(
                color: Colors.white,
              ),
            ),
          );
        }

        return VideoScreen(
          controller: controller,
          reel: reelsData[index],
        );
      },
    );
  }
}
