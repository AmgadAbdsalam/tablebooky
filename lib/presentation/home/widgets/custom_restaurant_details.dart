import 'package:booktable/app/app_state.dart';
import 'package:booktable/presentation/home/home_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'custom_restaurant_data_horizontal.dart';
import 'custom_restaurant_data_vertical.dart';

class CustomRestaurantDetails extends ConsumerWidget {
  const CustomRestaurantDetails({
    super.key,
    this.horizontalHeight = 235.0,
  });

  final double horizontalHeight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final da = ref.watch(homeProvider).restaurantData;
    final dir = ref.watch(homeProvider);
    final state = ref.watch(flowStateMangerProvider);

    if (state.isLoading) {
      return SizedBox(
        height: horizontalHeight,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    if (!state.hasData) {
      return SizedBox(
        height: horizontalHeight,
        child: const Center(
          child: Text('error', style: TextStyle(color: Colors.blue)),
        ),
      );
    }

    if (dir.isItemHorizonal) {
      return SizedBox(
        height: horizontalHeight,
        child: CustomRestaurantDataHorizontal(da: da),
      );
    }

    return CustomRestaurantDataVertical(da: da);
  }
}
