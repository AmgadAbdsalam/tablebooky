import 'package:booktable/presentation/resources/color_manager.dart';
import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.imageUrl,
    required this.onCameraTap,
  });

  final String imageUrl;
  final VoidCallback onCameraTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onCameraTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 98,
            height: 98,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: ColorManager.tertiary,
            ),
            child: ClipOval(
              child: imageUrl.isNotEmpty
                  ? Image.network(
                      imageUrl,
                      width: 98,
                      height: 98,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const Center(
                          child: SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: ColorManager.primary,
                            ),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return _buildPlaceholder();
                      },
                    )
                  : _buildPlaceholder(),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorManager.tertiary.withValues(alpha: 0.9),
                border: Border.all(
                  color: ColorManager.secondary,
                  width: 1.5,
                ),
              ),
              child: const Icon(
                Icons.camera_alt_outlined,
                color: ColorManager.primary,
                size: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholder() {
    return const Center(
      child: Icon(
        Icons.person,
        color: ColorManager.sub,
        size: 46,
      ),
    );
  }
}
