import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../resources/color_manager.dart';
import '../home_view_model.dart';

class CustomArrowWidget extends ConsumerWidget {
  const CustomArrowWidget({super.key, required this.icon, required this.index});

  final IconData icon;
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final res = ref.watch(homeProvider);

    return Container(
      height: 20,
      width: 20,
      decoration: BoxDecoration(
        color:
            (res.isItemHorizonal && index == 0) ||
                    (res.isItemVertical && index == 1)
                ? ColorManager.tertiary
                : ColorManager.secondary,
        borderRadius: BorderRadius.circular(5),
      ),
      child:
         index==0
              ? Icon(
                Icons.arrow_forward_outlined,
                color: ColorManager.primary,
                size: 15,
              )
              : Transform.rotate(
                angle: 3.14/2,
                child: Icon(
                  Icons.arrow_forward_outlined,
                  color: ColorManager.primary,
                  size: 15,
                ),
              ),
    );
  }
}
