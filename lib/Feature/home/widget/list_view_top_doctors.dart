import 'package:flutter/material.dart';
import 'package:project/Feature/home/widget/ToDoctorsWidgets.dart';

class ListViewTopDoctors extends StatelessWidget {
  const ListViewTopDoctors({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: ToDoctorsWidgets(),
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return SizedBox(height: 28);
      },
      itemCount: 10,
    );
  }
}
