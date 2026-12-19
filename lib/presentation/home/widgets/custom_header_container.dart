import 'package:flutter/material.dart';

import '../../resources/assets_manager.dart';
import '../../resources/color_manager.dart';
import '../../resources/strings_manager.dart';
import '../../resources/style_manager.dart';
import 'custom_text_filed_icon.dart';

class CustomHeaderContainer extends StatelessWidget {
  const CustomHeaderContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 15, top: 12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
          color: ColorManager.tertiary,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: Row(
            children: [
              Expanded(
                child: RichText(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  text: TextSpan(
                    style: StyleManager.getRegularStyle(
                      color: ColorManager.white,
                      fontSize: 14,
                    ),
                    text: AppStrings.welcome,
                    children: [
                      TextSpan(
                        style: StyleManager.getRegularStyle(
                          color: ColorManager.primary,
                          fontSize: 14,
                        ),
                        text: AppStrings.table,
                      ),
                      TextSpan(
                        style: StyleManager.getBoldStyle(
                          color: ColorManager.primary,
                          fontSize: 14,
                        ),
                        text: AppStrings.booky,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const CustomTextFiledIcon(),
              const SizedBox(width: 10),
              Image.asset(ImageAssets.textFiledIcon),
            ],
          ),
        ),
      ),
    );
  }
}
