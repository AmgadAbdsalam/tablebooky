
import 'dart:async';

import 'package:booktable/presentation/resources/assets_manager.dart';
import 'package:booktable/presentation/resources/color_manager.dart';
import 'package:booktable/presentation/resources/routes.dart';
import 'package:booktable/presentation/resources/style_manager.dart';
import 'package:flutter/material.dart';
import '../resources/strings_manager.dart';

class SplashView extends StatefulWidget{
  const SplashView({super.key});

  @override
  State<SplashView> createState() =>_SplashViewState();

}
class _SplashViewState extends State<SplashView>{
  Timer? _timer ;
  void _startCount() {
    _timer = Timer(const Duration(seconds: 2), _goNext);
  }

  @override
  void initState() {
    super.initState();
    _startCount();
  }

  void _goNext() {
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, Routes.mainRoute);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.secondary,
      body:SafeArea(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(AppStrings.table,style: StyleManager.getRegularStyle(color: ColorManager.primary,fontSize: 32),),
              Text(AppStrings.booky,style: StyleManager.getBoldStyle(color: ColorManager.primary,fontSize: 32),),
            ],
          ),

          Image.asset(ImageAssets.splashPic),
        ],
      )),
    );
  }
  @override
  void dispose() {
    super.dispose();
    _timer?.cancel();
  }
}