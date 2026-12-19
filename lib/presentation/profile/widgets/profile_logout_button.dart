import 'package:booktable/presentation/resources/color_manager.dart';
import 'package:booktable/presentation/resources/strings_manager.dart';
import 'package:booktable/presentation/resources/style_manager.dart';
import 'package:flutter/material.dart';

class ProfileLogoutButton extends StatelessWidget {
  const ProfileLogoutButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ColorManager.tertiary,
      borderRadius: BorderRadius.circular(6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 11),
          child: Text(
            AppStrings.logOut,
            style: StyleManager.getMediumStyle(
              color: ColorManager.primary,
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }
}
