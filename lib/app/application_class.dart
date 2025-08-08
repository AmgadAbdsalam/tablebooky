import 'package:flutter/material.dart';
import 'package:food_delivery/presentation/resources/routes.dart';
import 'package:food_delivery/presentation/resources/theme_manager.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(context),
      initialRoute: Routes.mainRoute,
      onGenerateRoute: RouteGenerator.getRoute,

    );
  }
}
