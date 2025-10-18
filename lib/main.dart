import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:hng_portfolioapp/reusables/stylings.dart';

import 'homepage.dart';

void main() {
  runApp(const MyApp());
}


ThemeData _lightTheme = ThemeData(
  brightness: Brightness.light,
  appBarTheme: const AppBarTheme(scrolledUnderElevation: 0,
      color: Colors.white),
  scaffoldBackgroundColor: Colors.white,);
ThemeData _darktheme = ThemeData(
  brightness: Brightness.dark,
  appBarTheme: const AppBarTheme(scrolledUnderElevation: 0,
      color: Colors.black),
  scaffoldBackgroundColor: Colors.black,);
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _lightTheme,
      darkTheme: _darktheme,
      home:  const Homepage(),
    );
  }
}

