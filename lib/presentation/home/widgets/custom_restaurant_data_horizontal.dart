import 'package:flutter/material.dart';

import '../../../domain/models.dart';
import '../../resources/assets_manager.dart';
import '../../resources/color_manager.dart';
import 'custom_available_dates.dart';
import 'custom_text_details.dart';

class CustomRestaurantDataHorizontal extends StatefulWidget {
  const CustomRestaurantDataHorizontal({
    super.key,
    required this.da,
  });

  final List<RestaurantData> da;

  @override
  State<CustomRestaurantDataHorizontal> createState() =>
      _CustomRestaurantDataState();
}

class _CustomRestaurantDataState
    extends State<CustomRestaurantDataHorizontal> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final cardWidth = (screenWidth * 0.44).clamp(160.0, 210.0);

    return ListView.builder(
      itemCount: widget.da.length,
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(right: 16),
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: SizedBox(
            width: cardWidth,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final hasBoundedHeight = constraints.hasBoundedHeight;
                final imageHeight = hasBoundedHeight
                    ? (constraints.maxHeight * 0.40).clamp(72.0, 120.0)
                    : 95.0;

                return Card(
                  clipBehavior: Clip.antiAlias,
                  color: ColorManager.white.withValues(alpha: .13),
                  child: Column(
                    mainAxisSize:
                        hasBoundedHeight ? MainAxisSize.max : MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: imageHeight,
                        width: double.infinity,
                        child: Image.asset(
                          ImageAssets.meal1,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (hasBoundedHeight)
                        Expanded(
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: CustomTextDetails(
                              restaurantData: widget.da[index],
                            ),
                          ),
                        )
                      else
                        CustomTextDetails(
                          restaurantData: widget.da[index],
                        ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: CustomAvailableDates(
                          date: widget.da[index].dates,
                          isVertical: false,
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
