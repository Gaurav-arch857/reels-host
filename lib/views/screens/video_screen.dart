import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../widgets/reels_actions.dart';
import '../widgets/expandable_caption.dart';

class VideoScreen extends StatefulWidget {
  final Map<String, dynamic> reel;
  final VideoPlayerController controller;

  const VideoScreen({
    super.key,
    required this.reel,
    required this.controller,
  });

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  bool isPlaying = true;
  bool muted = false;
  bool liked = false;
  bool showHeart = false;
  late int likesCount;

  @override
  void initState() {
    super.initState();
    likesCount = widget.reel["likes"] as int;
  }

  void togglePlay() {
    setState(() {
      if (isPlaying) {
        widget.controller.pause();
      } else {
        widget.controller.play();
      }
      isPlaying = !isPlaying;
    });
  }

  void toggleSound() {
    setState(() {
      muted = !muted;
      widget.controller.setVolume(muted ? 0.0 : 1.0);
    });
  }

  void toggleLike() {
    setState(() {
      if (liked) {
        liked = false;
        likesCount -= 1;
      } else {
        liked = true;
        likesCount += 1;
      }
    });
  }

  void handleDoubleTap() {
    toggleLike();
    setState(() => showHeart = true);
    Future.delayed(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      setState(() => showHeart = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isBuffering = widget.controller.value.isBuffering;
    final username = widget.reel["username"] as String;
    final caption = widget.reel["caption"] as String;
    final sound = widget.reel["sound"] as String;
    final profilePic = widget.reel["profilePic"] as String;

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: togglePlay,
        onDoubleTap: handleDoubleTap,
        child: Stack(
          children: [
            Positioned.fill(
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: widget.controller.value.size.width,
                  height: widget.controller.value.size.height,
                  child: VideoPlayer(widget.controller),
                ),
              ),
            ),

            if (isBuffering)
              const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),

            if (!isPlaying && !isBuffering)
              const Center(
                child: Icon(Icons.play_arrow, size: 80, color: Colors.white),
              ),

            if (showHeart)
              const Center(
                child: Icon(Icons.favorite, size: 100, color: Colors.white),
              ),

            Positioned(
              right: 15,
              bottom: 110,
              child: ReelsActions(
                likes: likesCount,
                liked: liked,
                onLikeTap: toggleLike,
              ),
            ),

            Positioned(
              left: 15,
              bottom: 110,
              child: IconButton(
                icon: Icon(
                  muted ? Icons.volume_off : Icons.volume_up,
                  color: Colors.white,
                  size: 32,
                ),
                onPressed: toggleSound,
              ),
            ),

            Positioned(
              left: 0,
              right: 80,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black54,
                      Colors.black87,
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundImage: NetworkImage(profilePic),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "@$username",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ExpandableCaption(text: caption),
                    const SizedBox(height: 4),
                    Text(
                      "Sound: $sound",
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
