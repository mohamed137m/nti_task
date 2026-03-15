import 'package:flutter/material.dart';
import 'package:project/Feature/onBoarding/view/widget/custom_text_widget.dart';
import 'package:project/Feature/main/main_screen.dart';
import 'package:project/constants/assets.dart';

class OnBoardingBody extends StatelessWidget {
  const OnBoardingBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(Assets.assetsImageOnBoarding, fit: BoxFit.fill),
          Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: Container(
              height: 350,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color(0xff1380A5),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const CustomTextWidget(title: 'اهلا بك في مؤسسة المسار'),
                      const SizedBox(height: 8),
                      const CustomTextWidget(
                        title: 'للفئات الخاصة',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),

                      const SizedBox(height: 20),

                      /// Login Button
                      SizedBox(
                        height: 60,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const MainScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            'تسجيل الدخول',
                            style: TextStyle(
                              color: Color(0xff1380A5),
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      /// Register Button
                      SizedBox(
                        height: 60,
                        child: ElevatedButton(
                          onPressed: () {},
                          child: const Text(
                            'إنشاء الحساب',
                            style: TextStyle(
                              color: Color(0xff1380A5),
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
