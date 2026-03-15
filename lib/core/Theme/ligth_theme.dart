import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  splashFactory: NoSplash.splashFactory,
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: Colors.blueAccent,
      shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(10)),
    ),
  ),
);
