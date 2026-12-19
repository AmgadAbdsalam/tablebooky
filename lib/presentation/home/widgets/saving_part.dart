import 'package:flutter/material.dart';

import '../../resources/assets_manager.dart';
import '../../resources/color_manager.dart';
import '../../resources/strings_manager.dart';
import '../../resources/style_manager.dart';

class SavingPart extends StatelessWidget {
  const SavingPart({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 35),
          child: Row(
            children: [
              Expanded(
                child: RichText(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  text: TextSpan(
                    text: AppStrings.your,
                    style: StyleManager.getBoldStyle(
                      color: ColorManager.white,
                      fontSize: 18,
                    ),
                    children: [
                      TextSpan(
                        text: AppStrings.savings,
                        style: StyleManager.getBoldStyle(
                          color: ColorManager.primary,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Image.asset(ImageAssets.explainIcon),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Divider(color: ColorManager.primary),
        ),
        const SizedBox(height: 15),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                alignment: Alignment.center,
                height: 38,
                decoration: BoxDecoration(
                  color: ColorManager.tertiary,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: RichText(
                  text: TextSpan(
                    text: AppStrings.twenty,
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
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  AppStrings.onYourRecentBookings,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: StyleManager.getRegularStyle(color: ColorManager.sub),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
