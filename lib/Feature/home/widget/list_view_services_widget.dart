
import 'package:flutter/material.dart';
import 'package:project/Feature/home/model/services_item_model.dart';
import 'package:project/Feature/home/widget/ServicesItem.dart';

class ListViewServicesWidget extends StatelessWidget {
  const ListViewServicesWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: listModelServices.length,
          itemBuilder: (BuildContext context, int index) {
            return ServicesItem(modelServices: listModelServices[index]);
          },
          separatorBuilder: (BuildContext context, int index) {
            return SizedBox(width: 16);
          },
        ),
      ),
    );
  }
}
