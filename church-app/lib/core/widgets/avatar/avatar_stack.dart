import 'package:flutter/material.dart';

class AvatarStack extends StatelessWidget {
  final List<String> images;
  final double size;
  final double overlap;

  const AvatarStack({
    super.key,
    this.images = const ["assets/images/static_imgs/avatar/avatar_4.jpg","assets/images/static_imgs/avatar/avatar_6.jpg","assets/images/static_imgs/avatar/avatar_7.jpg","assets/images/static_imgs/avatar/avatar_1.jpg","assets/images/static_imgs/avatar/avatar_2.jpg"],
    this.size = 30,
    this.overlap = 0.6,
  });

  @override
  Widget build(BuildContext context) {
    final visibleImages = images.take(5).toList();
    final extraCount = images.length - 5;
    final totalItems = extraCount > 0
        ? visibleImages.length + 1
        : visibleImages.length;

    final width = size + (totalItems - 1) * size * overlap;

    return SizedBox(
      height: size,
      width: width,
      child: Stack(
        children: [
          for (int i = 0; i < visibleImages.length; i++)
            Positioned(
              left: i * size * overlap,
              child: CircleAvatar(
                radius: size / 2,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: size / 2 - 2,
                  backgroundImage: AssetImage(visibleImages[i]),
                ),
              ),
            ),
          if (extraCount > 0)
            Positioned(
              left: visibleImages.length * size * overlap,
              child: CircleAvatar(
                radius: size / 2,
                backgroundColor: Colors.grey.shade300,
                child: Text(
                  "+$extraCount",
                  style: const TextStyle(fontSize: 11),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
