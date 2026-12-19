import 'package:booktable/presentation/home/home_view_model.dart';
import 'package:booktable/presentation/home/widgets/custom_discount_widgets.dart';
import 'package:booktable/presentation/home/widgets/custom_header_container.dart';
import 'package:booktable/presentation/home/widgets/custom_restaurant_details.dart';
import 'package:booktable/presentation/home/widgets/our_restaurant_row.dart';
import 'package:booktable/presentation/home/widgets/saving_part.dart';
import 'package:booktable/presentation/home/widgets/two_buton_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../resources/color_manager.dart';

class HomeView extends ConsumerStatefulWidget {
  const HomeView({super.key});

  @override
  ConsumerState<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<HomeView> {
  @override
  void initState() {
    Future.microtask(() => ref.read(homeProvider.notifier).getHomeData());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final availableHeight = constraints.maxHeight;
          final discountHeight = (availableHeight * 0.17).clamp(95.0, 155.0);
          final restaurantSectionHeight =
              (availableHeight * 0.34).clamp(225.0, 290.0);
          final sectionGap = (availableHeight * 0.022).clamp(10.0, 24.0);

          return SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 24),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: availableHeight),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      const CustomHeaderContainer(),
                      SizedBox(height: sectionGap),
                      CustomDiscountWidgets(height: discountHeight),
                      const TwoButtonContainer(),
                      SizedBox(height: sectionGap * 1.2),
                      const OurRestaurantRow(),
                      const SizedBox(height: 8),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: Divider(color: ColorManager.primary),
                      ),
                      const SizedBox(height: 8),
                      CustomRestaurantDetails(
                        horizontalHeight: restaurantSectionHeight,
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      SizedBox(height: sectionGap),
                      const SavingPart(),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
