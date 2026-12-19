import 'package:booktable/presentation/resources/strings_manager.dart';
import 'package:booktable/presentation/splash/splash_view.dart';
import 'package:flutter/material.dart';

import '../../app/di.dart';
import '../main/main_view.dart';


class Routes {
  static const String mainRoute = "/";
  static const String homeRoute = "/home";
  static const String splashRoute = "/splashRoute";

}
class RouteGenerator{
  static Route<dynamic> getRoute(RouteSettings sitting){
    switch(sitting.name){
      case  Routes.splashRoute :
        initHomeModule();
        return MaterialPageRoute(builder: (_)=>SplashView());
      case  Routes.mainRoute :
        initHomeModule();
        return MaterialPageRoute(builder: (_)=>MainView());
      default :
        return unDefinedRoute();
    }


}
  static Route<dynamic> unDefinedRoute() {
    return MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(
            title: const Text(
               AppStrings.noRouteFount),
          ),
          body: const Center(
              child: Text(
                  AppStrings.noRouteFount)),
        ));
  }
}