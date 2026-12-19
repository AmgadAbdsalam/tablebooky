import 'package:flutter/material.dart';

import 'color_manager.dart';


ThemeData getApplicationTheme(BuildContext context) {
  return ThemeData(
    scaffoldBackgroundColor: ColorManager.secondary,
    bottomAppBarTheme: BottomAppBarThemeData(color: ColorManager.secondary),


    //     scaffoldBackgroundColor: ColorManager.lightGray,
    //     //  lisTile
    //     listTileTheme: ListTileThemeData(
    //       titleTextStyle: StyleManager.getMediumStyle(color: ColorManager.yellow,fontSize: 12),
    //       subtitleTextStyle: StyleManager.getMediumStyle(color: ColorManager.babyBlue,fontSize: 14),
    //     ),
    //     // input decoration
    //     inputDecorationTheme: InputDecorationTheme(
    //
    //       fillColor: ColorManager.green,
    //
    //       enabledBorder: OutlineInputBorder(
    //           borderSide: BorderSide(color: ColorManager.lightGray, width: 1.5),
    //           borderRadius: const BorderRadius.all(Radius.circular(20)),
    //     ),
    //       focusedBorder: OutlineInputBorder(
    //
    //         borderSide: BorderSide(color: ColorManager.darkGray, width: 1.5),
    //         borderRadius: const BorderRadius.all(Radius.circular(20)),
    //       ),
    //       hintStyle: StyleManager.getRegularStyle(color: ColorManager.vertLightGray),
    //       contentPadding: const EdgeInsets.all(8),
    //       prefixIconColor: ColorManager.darkGray,
    //
    //     ),
    //     // text selection
    //     textSelectionTheme: TextSelectionThemeData(
    //       cursorColor:ColorManager.darkGray ,
    //     ),
    //     textTheme: TextTheme(
    //       bodyLarge: StyleManager.getRegularStyle(color: ColorManager.babyBlue,fontSize: 15),
    //     ),
    //
    //     //  elevated button
    //     elevatedButtonTheme: ElevatedButtonThemeData(
    //       style: ElevatedButton.styleFrom(
    //         textStyle: StyleManager.getMediumStyle(color: ColorManager.white,fontSize: 14,),
    //         shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    //         backgroundColor: ColorManager.yellow,
    //         foregroundColor: ColorManager.white,
    //
    //       )
    //     ),
    //     // slider theme
    //     sliderTheme: SliderThemeData(
    //       trackHeight: 4,
    //    activeTrackColor: ColorManager.yellow,
    //    thumbColor: ColorManager.yellow,
    //    inactiveTrackColor: ColorManager.light,
    //    //overlayColor: ColorManager.yellow,
    //    overlayShape: RoundSliderOverlayShape(
    //      overlayRadius: 20,
    //    ),
    //    thumbShape: RoundSliderThumbShape(
    //    enabledThumbRadius: 7,
    //      pressedElevation: 4,
    //
    // ),
    //     ),
  );
}
