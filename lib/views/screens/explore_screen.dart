import 'package:flutter/material.dart';
import '../../data/reels_data.dart';
import '../widgets/reel_thumbnail.dart';

class ExploreScreen extends StatelessWidget {
  final void Function(int index)? onReelSelected;

  const ExploreScreen({
    super.key,
    this.onReelSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: GridView.builder(
          padding: const EdgeInsets.all(6),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 6,
            mainAxisSpacing: 6,
          ),
          itemCount: reelsData.length,
          itemBuilder: (context, index) {
            final reel = reelsData[index];

            return ReelThumbnail(
              videoUrl: reel['url'],
              onTap: () {
                onReelSelected?.call(index);
              },
            );
          },
        ),
      ),
    );
  }
}
