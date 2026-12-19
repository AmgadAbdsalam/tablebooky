import 'package:booktable/presentation/resources/assets_manager.dart';
import 'package:booktable/presentation/resources/color_manager.dart';
import 'package:booktable/presentation/resources/strings_manager.dart';
import 'package:booktable/presentation/resources/style_manager.dart';
import 'package:flutter/material.dart';

class ProfileSavingsSection extends StatelessWidget {
  const ProfileSavingsSection({
    super.key,
    required this.savingsAmount,
    required this.onInfoTap,
  });

  final int savingsAmount;
  final VoidCallback onInfoTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Divider(
            color: ColorManager.primary.withValues(alpha: 0.25),
            thickness: 0.8,
            height: 1,
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Stack(
            alignment: Alignment.center,
            children: [
              RichText(
                text: TextSpan(
                  text: AppStrings.your,
                  style: StyleManager.getBoldStyle(
                    color: ColorManager.white,
                    fontSize: 17,
                  ),
                  children: [
                    TextSpan(
                      text: AppStrings.savings,
                      style: StyleManager.getBoldStyle(
                        color: ColorManager.primary,
                        fontSize: 17,
                      ),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: onInfoTap,
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Image.asset(
                      ImageAssets.explainIcon,
                      width: 20,
                      height: 20,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.info_outline,
                          color: ColorManager.tertiary,
                          size: 20,
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 14,
            runSpacing: 8,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: ColorManager.tertiary,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: RichText(
                  text: TextSpan(
                    text: '$savingsAmount ',
                    style: StyleManager.getBoldStyle(
                      color: ColorManager.primary,
                      fontSize: 20,
                    ),
                    children: [
                      TextSpan(
                        text: AppStrings.dollars,
                        style: StyleManager.getBoldStyle(
                          color: ColorManager.primary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Text(
                AppStrings.onYourRecentBookings,
                style: StyleManager.getRegularStyle(
                  color: ColorManager.sub,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Divider(
            color: ColorManager.primary.withValues(alpha: 0.25),
            thickness: 0.8,
            height: 1,
          ),
        ),
      ],
    );
  }
}
