
import 'package:flutter/material.dart';

import '../../resources/color_manager.dart';

class CustomTextFiledIcon extends StatelessWidget {
  const CustomTextFiledIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 5,
          width: 5,
          decoration: BoxDecoration(
            color: ColorManager.primary,
            borderRadius: BorderRadius.circular(5),

          ),
        ),
        Container(
          height: 18,
          width: 1,
          color: ColorManager.primary,

        ),
        Container(
          height: 5,
          width: 5,
          decoration: BoxDecoration(
            color: ColorManager.primary,
            borderRadius: BorderRadius.circular(5),

          ),
        ),
      ],
    );
  }
}
