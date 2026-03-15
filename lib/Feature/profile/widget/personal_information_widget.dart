import 'package:flutter/material.dart';
import 'package:project/core/components/text_widgets.dart';

class PersonalInformationWidget extends StatelessWidget {
  const PersonalInformationWidget({
    super.key,
    required this.title,
    required this.supTitle,
  });
  final String title;
  final String supTitle;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidgets(
            title: title,
            fontSize: 12,
            color: Colors.red,
            fontWidget: FontWeight.normal,
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextWidgets(
                title: supTitle,
                fontSize: 18,
                color: Colors.black,
                fontWidget: FontWeight.normal,
              ),
              GestureDetector(
                onTap: () {},
                child: const Icon(Icons.edit, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
