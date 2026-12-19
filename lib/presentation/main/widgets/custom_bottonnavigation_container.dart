import 'package:flutter/material.dart';

import '../../resources/color_manager.dart';
import '../../resources/style_manager.dart';


class CustomBottomNavigationContainer extends StatelessWidget {
  const CustomBottomNavigationContainer({super.key, required this.text, required this.assetIcon});
  final String text;
  final String assetIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 35.5,
        padding: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: ColorManager.sub.withAlpha(50),
        ),
        child: Row(
          children: [
            Image.asset(assetIcon,color: ColorManager.primary,),
            SizedBox(width: 10,),
            Text(text,style: StyleManager.getSemiBoldStyle(color: ColorManager.primary,)),
          ],
    )
    );
  }
}
