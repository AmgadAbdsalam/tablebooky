import 'package:flutter/material.dart';

import 'fonts_manager.dart';

class StyleManager{
static  TextStyle _getTextStyle(double fontSize, FontWeight fontWeigh, Color color,
      {FontStyle fontStyle = FontStyle.normal}) {
    return TextStyle(
        fontSize: fontSize,
        fontFamily: FontConstant.fontFamily,
        fontStyle: fontStyle,
        fontWeight: fontWeigh,
        color: color);
  }
//regular
 static  TextStyle getRegularStyle({double fontSize = 12, required Color color,FontStyle fontStyle = FontStyle.normal}){
    return _getTextStyle(fontSize, FontWeightManager.regular, color,fontStyle: fontStyle);
  }
// medium
  static TextStyle getMediumStyle({double fontSize = 12, required Color color,FontStyle fontStyle = FontStyle.normal}){
    return _getTextStyle(fontSize, FontWeightManager.medium, color,fontStyle: fontStyle);
  }// semi bold
  static TextStyle getSemiBoldStyle({double fontSize = 12, required Color color,FontStyle fontStyle = FontStyle.normal}){
    return _getTextStyle(fontSize, FontWeightManager.medium, color,fontStyle: fontStyle);
  }
//bold
  static TextStyle getBoldStyle({double fontSize = 14, required Color color,FontStyle fontStyle = FontStyle.normal}){
    return _getTextStyle(fontSize, FontWeightManager.bold, color,fontStyle: fontStyle);
  }
}
