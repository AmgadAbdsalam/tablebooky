import 'package:booktable/presentation/resources/color_manager.dart';
import 'package:flutter/material.dart';

import '../../../domain/models.dart';
import '../../resources/assets_manager.dart';
import 'custom_available_dates.dart';
import 'custom_text_details.dart';

class CustomRestaurantDataVertical extends StatefulWidget {
  final List<RestaurantData> da;
  const CustomRestaurantDataVertical({super.key, required this.da});

  @override
  State<CustomRestaurantDataVertical> createState() =>
      _CustomRestaurantDataVerticalState();
}

class _CustomRestaurantDataVerticalState
    extends State<CustomRestaurantDataVertical> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: widget.da.length,
      itemBuilder: (context, index) {
        final item = widget.da[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 5),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 120),
            child: Card(
              color: ColorManager.white.withValues(alpha: .13),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: SizedBox(
                            height: 70,
                            width: 90,
                            child: Image.asset(
                              ImageAssets.meal1,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: CustomTextDetails(restaurantData: item),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    CustomAvailableDates(date: item.dates),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
