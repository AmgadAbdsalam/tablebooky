import 'package:flutter/material.dart';
import 'package:food_delivery/presentation/main/main_view.dart';
import 'package:food_delivery/presentation/resources/strings_manager.dart';

class Routes {
  static const String mainRoute = "/";
  static const String homeRoute = "/home";

}
class RouteGenerator{
  static Route<dynamic> getRoute(RouteSettings sitting){
    switch(sitting.name){
      case  Routes.mainRoute :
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