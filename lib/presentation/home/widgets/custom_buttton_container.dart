import 'package:flutter/material.dart';

import '../../resources/color_manager.dart';
import '../../resources/style_manager.dart';


class CustomButtonContainer extends StatelessWidget {
  const CustomButtonContainer({super.key, required this.text, required this.containerColor, required this.textColor});
  final String text;
  final Color containerColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(

      alignment: Alignment.center,
      height: 30,
      width: 108,
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(
          color: ColorManager.primary,
          width: 1,
        )
      ),
      child: Text(text,style: StyleManager.getBoldStyle(color: textColor,fontSize: 10),),
    );
  }
}
