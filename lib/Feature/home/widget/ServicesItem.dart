import 'package:flutter/material.dart';
import 'package:project/Feature/home/model/services_item_model.dart';
class ServicesItem extends StatelessWidget {
  const ServicesItem({super.key, required this.modelServices});
  final ServicesItemModel modelServices;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 34, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Image.asset(modelServices.image),
          Text(
            modelServices.title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
