import 'package:booktable/presentation/resources/color_manager.dart';
import 'package:booktable/presentation/resources/style_manager.dart';
import 'package:flutter/material.dart';

class CustomAvailableDates extends StatelessWidget {
  final List<String> date;
  final bool isVertical;

  const CustomAvailableDates({
    super.key,
    required this.date,
    this.isVertical = true,
  });

  @override
  Widget build(BuildContext context) {
    final maxItems = isVertical ? 5 : 3;
    final visibleDates = date.take(maxItems).toList();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: visibleDates.map((item) {
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Container(
              constraints: const BoxConstraints(minHeight: 20, minWidth: 35),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              color: ColorManager.primary,
              alignment: Alignment.center,
              child: Text(
                item,
                style: StyleManager.getBoldStyle(
                  color: ColorManager.secondary,
                  fontSize: 8,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
