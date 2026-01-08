import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class ReelsController extends GetxController {
  final urls = <String>[
    "https://cdn.coverr.co/videos/coverr-a-man-walks-in-the-forest-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-woman-smiling-in-the-sunlight-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-snowfall-in-the-woods-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-a-runner-training-outdoors-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-city-street-lights-at-night-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-aesthetic-coffee-pour-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-waves-crashing-on-rocks-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-slow-motion-hair-flip-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-driving-through-the-mountains-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-sunset-over-the-city-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-dramatic-clouds-over-mountains-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-aesthetic-city-traffic-timelapse-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-silhouette-of-man-at-sunset-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-woman-standing-in-windy-field-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-rain-drops-on-window-aesthetic-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-aerial-view-of-a-coastal-road-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-slow-motion-smoke-aesthetic-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-city-reflections-after-rain-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-man-walking-through-neon-lit-street-vertical-1080p.mp4",
    "https://cdn.coverr.co/videos/coverr-sunset-glow-on-ocean-waves-vertical-1080p.mp4",
  ];

  final controllers = <VideoPlayerController>[];
  int currentIndex = 0;

  @override
  void onInit() {
    super.onInit();
    _initVideos();
  }

  void _initVideos() {
    for (var i = 0; i < urls.length; i++) {
      var c = VideoPlayerController.network(urls[i]);
      controllers.add(c);

      c.initialize().then((_) {
        c.setLooping(true);
        if (i == 0) {
          c.play(); // first reel auto-plays
        }
        update();
      });
    }
  }

  void onPageChanged(int index) {
    if (index < 0 || index >= controllers.length) return;

    if (currentIndex < controllers.length) {
      controllers[currentIndex].pause();
    }

    currentIndex = index;

    var ctrl = controllers[currentIndex];
    if (ctrl.value.isInitialized) {
      ctrl.play();
    } else {
      // play() is queued and will start after initialize()
      ctrl.play();
    }

    update();
  }

  VideoPlayerController? controllerAt(int index) {
    if (index < 0 || index >= controllers.length) return null;
    return controllers[index];
  }

  int get length => urls.length;

  @override
  void onClose() {
    for (var c in controllers) {
      c.dispose();
    }
    super.onClose();
  }
}
