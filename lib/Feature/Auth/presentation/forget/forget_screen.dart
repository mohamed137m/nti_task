import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:project/constants/assets.dart';
import 'package:project/core/components/hadar_widget_text.dart';

class ForgetScreen extends StatelessWidget {
  const ForgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(Assets.assetsImageLogin, fit: BoxFit.fill),
          Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: Container(
              height: 550,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0xff1380A5),
                borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    SizedBox(height: 92),
                    HadarWidgetText(titleText: 'أدخل رمز التحقق OTP '),
                    HadarWidgetText(
                      titleText: 'لقد أرسلنا الكود الخاص بك إلى 010*****000.',
                    ),
                    HadarWidgetText(titleText: 'سينتهي هذا الكود في 00:30'),
                    SizedBox(height: 26),
                    Pinput(
                      length: 6,
                      defaultPinTheme: PinTheme(
                        width: 35,
                        height: 50,
                        textStyle: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: Colors.black),
                        ),
                      ),
                      onCompleted: (pin) {
                        print("OTP: $pin");
                      },
                    ),
                    SizedBox(height: 74),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        shadowColor: Colors.black,
                        elevation: 8,
                        backgroundColor: Color(0xffEEEEEE),
                        foregroundColor: Colors.black,
                        fixedSize: Size(229.16665649414062, 40),
                      ),
                      child: Text('تأكيد'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
