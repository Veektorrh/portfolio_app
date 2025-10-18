import 'package:flutter/material.dart';

ThemeData LightMode = ThemeData(
  brightness: Brightness.light,
  colorScheme:  ColorScheme.light(
    background: Colors.white,
    primary: Colors.deepPurple.shade300,
    secondary: Colors.white

  )

);
ThemeData DarkMode = ThemeData(
brightness: Brightness.dark,
colorScheme:  ColorScheme.dark(
background: Colors.black12,
primary: Colors.grey.shade800,
secondary: Colors.grey.shade700

)
);