import 'dart:io';
import 'package:flutter/material.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:path_provider/path_provider.dart';

class ReelThumbnail extends StatefulWidget {
  final String videoUrl;
  final VoidCallback onTap;

  const ReelThumbnail({
    super.key,
    required this.videoUrl,
    required this.onTap,
  });

  @override
  State<ReelThumbnail> createState() => _ReelThumbnailState();
}

class _ReelThumbnailState extends State<ReelThumbnail> {
  String? _thumbnailPath;

  @override
  void initState() {
    super.initState();
    _generateThumbnail();
  }

  Future<void> _generateThumbnail() async {
    final tempDir = await getTemporaryDirectory();

    final path = await VideoThumbnail.thumbnailFile(
      video: widget.videoUrl,
      thumbnailPath: tempDir.path,
      imageFormat: ImageFormat.JPEG,
      timeMs: 1000,
      quality: 75,
    );

    if (!mounted) return;

    setState(() {
      _thumbnailPath = path;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.grey.shade900,
        ),
        clipBehavior: Clip.antiAlias,
        child: _thumbnailPath == null
            ? const Center(
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white54,
                  ),
                ),
              )
            : Image.file(
                File(_thumbnailPath!),
                fit: BoxFit.cover,
              ),
      ),
    );
  }
}
