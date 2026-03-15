import 'package:flutter/material.dart';
import 'package:project/Feature/Auth/presentation/login/login_screen.dart';
import 'package:project/core/Theme/ligth_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
       home: LoginScreen());
  }
}
