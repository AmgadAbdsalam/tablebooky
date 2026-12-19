import 'package:booktable/domain/models.dart';
import 'package:flutter/material.dart';

import '../../resources/color_manager.dart';
import '../../resources/style_manager.dart';

class CustomTextDetails extends StatelessWidget {
  final RestaurantData restaurantData;
  const CustomTextDetails({super.key, required this.restaurantData});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10, right: 10),
          child: Text(
            restaurantData.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: StyleManager.getBoldStyle(
              color: ColorManager.white,
              fontSize: 10,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Flexible(
          fit: FlexFit.loose,
          child: Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Text(
              restaurantData.address,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: StyleManager.getRegularStyle(
                color: ColorManager.sub,
                fontSize: 8,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.only(left: 10, right: 10),
          child: Text(
            restaurantData.available,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: StyleManager.getRegularStyle(
              color: ColorManager.sub,
              fontSize: 8,
            ),
          ),
        ),
      ],
    );
  }
}
