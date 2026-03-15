
import 'package:flutter/material.dart';

class RichTextWidget extends StatelessWidget {
  const RichTextWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        children: [
          const TextSpan(text: 'Hello '),
          TextSpan(
            text: 'Hamza',
            style: const TextStyle(color: Colors.blueGrey),
          ),
        ],
      ),
    );
  }
}
