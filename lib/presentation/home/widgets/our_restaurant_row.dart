import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../resources/color_manager.dart';
import '../../resources/strings_manager.dart';
import '../../resources/style_manager.dart';
import '../home_view_model.dart';
import 'custom_arrow_containr.dart';

class OurRestaurantRow extends ConsumerWidget {
  const OurRestaurantRow({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 35),
      child: Row(
        children: [
          Expanded(
            child: RichText(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              text: TextSpan(
                style: StyleManager.getSemiBoldStyle(
                  color: ColorManager.white,
                  fontSize: 18,
                ),
                text: AppStrings.our,
                children: [
                  TextSpan(
                    style: StyleManager.getBoldStyle(
                      color: ColorManager.primary,
                      fontSize: 18,
                    ),
                    text: AppStrings.restaurants,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              ref.read(homeProvider.notifier).setItemsHorizontal();
            },
            child: const CustomArrowWidget(
              icon: Icons.arrow_forward_outlined,
              index: 0,
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              ref.read(homeProvider.notifier).setItemsVertical();
            },
            child: const CustomArrowWidget(
              icon: Icons.arrow_downward,
              index: 1,
            ),
          ),
        ],
      ),
    );
  }
}
