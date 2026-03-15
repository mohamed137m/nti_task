import 'package:flutter/material.dart';

class HadarWidgetText extends StatelessWidget {
  const HadarWidgetText({super.key, required this.titleText});
  final String titleText;

  @override
  Widget build(BuildContext context) {
    return Text(
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.center,
      titleText,
      style: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
