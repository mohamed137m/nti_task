import 'package:flutter/material.dart';
import 'package:project/Feature/profile/widget/personal_information_widget.dart';
import 'package:project/constants/assets.dart';
import 'package:project/core/components/text_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue,
        title: Text('Profile'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 320,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  TextWidgets(
                    title: 'Set up your profile',
                    fontSize: 16,
                    fontWidget: FontWeight.normal,
                    color: Colors.white,
                  ),
                  TextWidgets(
                    textAlign: TextAlign.center,
                    title:
                        'Update your profile to connect your doctor with \nbetter impression.',
                    fontSize: 16,
                    fontWidget: FontWeight.normal,
                    color: Colors.white,
                  ),
                  SizedBox(height: 22),
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundImage: AssetImage(Assets.assetsImageDoctorsM),
                      ),
                      Positioned(
                        bottom: 3,
                        right: 1,
                        child: Container(
                          alignment: Alignment.center,
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: const Color(
                              0xff677294,
                            ).withValues(alpha: .80),
                          ),
                          child: IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.camera_alt,
                              color: Colors.white,
                              size: 21,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  TextWidgets(
                    title: 'Mohamed Reda',
                    fontSize: 18,
                    color: Colors.white,
                    fontWidget: FontWeight.bold,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 16,
              ),
              child: TextWidgets(title: 'Personal information', fontSize: 18),
            ),
            PersonalInformationWidget(title: 'Name', supTitle: 'Mohamed Reda'),
            SizedBox(height: 16),
            PersonalInformationWidget(
              title: 'Contact Number',
              supTitle: '+8801800000000',
            ),
            SizedBox(height: 16),
            PersonalInformationWidget(
              title: 'Date of birth',
              supTitle: 'DD MM YYYY',
            ),
            SizedBox(height: 16),
            PersonalInformationWidget(
              title: 'Location',
              supTitle: 'Add Details',
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
