import 'package:flutter/material.dart';

import '../../resources/color_manager.dart';
import '../../resources/strings_manager.dart';
import 'custom_buttton_container.dart';

class TwoButtonContainer extends StatelessWidget {
  const TwoButtonContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomButtonContainer(text: AppStrings.bookNow, containerColor: ColorManager.primary, textColor:ColorManager.secondary ),
        SizedBox(width: 20,),
        CustomButtonContainer(text: AppStrings.explore, containerColor: ColorManager.secondary, textColor:ColorManager.primary ),
      ],
    );
  }
}
