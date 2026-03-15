import 'package:flutter/material.dart';

class TextWidgets extends StatelessWidget {
  const TextWidgets({
    super.key,
    required this.title,
    this.fontSize,
    this.color,
    this.fontWidget, this.textAlign,
  });
  final String title;
  final double? fontSize;
  final Color? color;
  final TextAlign? textAlign;
  final FontWeight? fontWidget;
  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: textAlign,
       title,
      style: TextStyle(
        color: color ?? Colors.black,
        fontSize: fontSize ?? 24,
        fontWeight: fontWidget ?? FontWeight.bold,
      ),
    );
  }
}
