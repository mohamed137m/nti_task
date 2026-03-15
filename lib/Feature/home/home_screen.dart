import 'package:flutter/material.dart';
import 'package:project/Feature/home/widget/RichTextWidget.dart';
import 'package:project/Feature/home/widget/SearchWidget.dart';
import 'package:project/Feature/home/widget/ServicesWidget.dart';
import 'package:project/Feature/home/widget/list_view_services_widget.dart';
import 'package:project/Feature/home/widget/list_view_top_doctors.dart';
import 'package:project/constants/assets.dart';
import 'package:project/core/components/text_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Image.asset(Assets.assetsImagePerson),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 16)),
          SliverToBoxAdapter(child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: RichTextWidget(),
          )),
          SliverToBoxAdapter(child: SizedBox(height: 16)),
          SliverToBoxAdapter(child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SearchWidget(),
          )),
          SliverToBoxAdapter(child: SizedBox(height: 40)),
          SliverToBoxAdapter(child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: ServicesWidget(),
          )),
          SliverToBoxAdapter(child: SizedBox(height: 40)),
          SliverToBoxAdapter(child: ListViewServicesWidget()),
          SliverToBoxAdapter(child: SizedBox(height: 32)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextWidgets(title: 'Top Doctors'),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 40)),
          ListViewTopDoctors(),
        ],
      ),
    );
  }
}
