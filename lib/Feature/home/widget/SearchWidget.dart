import 'package:flutter/material.dart';
import 'package:project/constants/assets.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.4),
                  blurRadius: 7,
                ),
              ],
            ),
            child: TextFormField(
              decoration: InputDecoration(
                contentPadding: EdgeInsets.zero,
                hintText: 'Search',
                hintStyle: TextStyle(color: Colors.grey),
                prefixIcon: Image.asset(Assets.assetsIconsSearch),
                filled: true,
                fillColor: Color(0xffFAFAFA),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 32),
        Image.asset(Assets.assetsIconsFilter, width: 32, height: 32),
      ],
    );
  }
}
