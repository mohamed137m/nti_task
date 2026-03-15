import 'package:flutter/material.dart';

class CustomTextWidget extends StatelessWidget {
  const CustomTextWidget({
    super.key,
    required this.title,
    this.fontSize,
    this.fontWeight,
  });
  final String title;
  final double? fontSize;
  final FontWeight? fontWeight;
  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: TextAlign.center,
      title,
      style: TextStyle(
        color: Colors.white,
        fontSize: fontSize ?? 20,
        fontWeight: fontWeight ?? FontWeight.w700,
      ),
    );
  }
}
