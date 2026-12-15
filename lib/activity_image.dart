import 'package:flutter/material.dart';

class ActivityImage extends StatelessWidget {
  final String imageAsset;
  final double height;

  const ActivityImage({
    super.key,
    required this.imageAsset,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      imageAsset,
      key: ValueKey(imageAsset),
      width: double.infinity,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: double.infinity,
          height: height,
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.broken_image_outlined, size: 40),
              SizedBox(height: 8),
              Text('ไม่สามารถโหลดรูปภาพได้'),
            ],
          ),
        );
      },
    );
  }
}
