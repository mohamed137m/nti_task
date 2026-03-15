
import 'package:flutter/material.dart';
import 'package:project/constants/assets.dart';
import 'package:project/core/components/text_widgets.dart';

class ToDoctorsWidgets extends StatelessWidget {
  const ToDoctorsWidgets({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 23, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Color(0xffFAFAFA),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 7,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(Assets.assetsImageDoctorsM),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextWidgets(title: 'Dr. Hamza Tariq', fontSize: 16),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amberAccent),
                        TextWidgets(
                          title: '4.9',
                          fontSize: 12,
                          fontWidget: FontWeight.normal,
                        ),
                      ],
                    ),
                  ],
                ),
                TextWidgets(
                  title: 'Senior Surgeon',
                  fontSize: 16,
                  fontWidget: FontWeight.normal,
                  color: Colors.grey,
                ),
                Row(
                  children: [
                    Icon(Icons.timer_outlined, size: 16),
                    TextWidgets(
                      title: '10:30 AM-3:30',
                      fontSize: 12,
                      fontWidget: FontWeight.normal,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextWidgets(
                      title: r'Fee: $12',
                      fontSize: 16,
                      fontWidget: FontWeight.normal,
                      color: Colors.grey,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.black,
                      ),
                      child: IconButton(
                        color: Colors.white,
                        onPressed: () {},
                        icon: Icon(Icons.arrow_forward),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
