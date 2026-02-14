import 'package:flutter/material.dart';

class ProfileAvatarWidget extends StatelessWidget {
  final String imageUrl;
  final VoidCallback? onEdit;
  final double radius;

  const ProfileAvatarWidget({
    super.key,
    required this.imageUrl,
    this.onEdit,
    this.radius = 60,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor: Colors.grey.shade200,
          backgroundImage: NetworkImage(imageUrl),
          onBackgroundImageError: (context, error) {
            // Handle error, maybe show a fallback icon
          },
          child: imageUrl.isEmpty
              ? Icon(Icons.person, size: radius, color: Colors.grey)
              : null,
        ),
        if (onEdit != null)
          Positioned(
            bottom: 0,
            right: 4,
            child: GestureDetector(
              onTap: onEdit,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.camera_alt,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
