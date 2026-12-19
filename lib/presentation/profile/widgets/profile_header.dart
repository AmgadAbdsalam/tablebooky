import 'package:booktable/presentation/resources/color_manager.dart';
import 'package:booktable/presentation/resources/strings_manager.dart';
import 'package:booktable/presentation/resources/style_manager.dart';
import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              InkWell(
                onTap: onBack,
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 6,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.chevron_left,
                        color: ColorManager.primary,
                        size: 28,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        AppStrings.yourProfile,
                        style: StyleManager.getMediumStyle(
                          color: ColorManager.sub,
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Divider(
            color: ColorManager.primary,
            thickness: 0.9,
            height: 1,
          ),
        ),
      ],
    );
  }
}
