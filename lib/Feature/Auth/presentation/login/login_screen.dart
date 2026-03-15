import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:project/Feature/Auth/presentation/Register/register_screen.dart';
import 'package:project/Feature/Auth/presentation/forget/forget_screen.dart';
import 'package:project/Feature/Auth/presentation/login/controller/login_controller_provider.dart';
import 'package:project/Feature/main/main_screen.dart';
import 'package:project/constants/assets.dart';
import 'package:project/core/components/hadar_widget_text.dart';
import 'package:project/core/components/text_form_field_widget.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => LoginControllerProvider(),
      child: Scaffold(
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
                  padding: const EdgeInsets.symmetric(horizontal: 32.0),
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      HadarWidgetText(
                        titleText:
                            'أهلا بك نحن سعداء بعودتك\nمن فضلك قم بتسجيل الدخول',
                      ),
                      SizedBox(height: 26),
                      TextFormFieldWidget(
                        hintText: 'رقم الهاتف',
                        suffixIcon: Icon(
                          Icons.contact_phone_outlined,
                          color: Colors.blueAccent,
                        ),
                      ),
                      SizedBox(height: 20),
                      Consumer<LoginControllerProvider>(
                        builder:
                            (BuildContext context, controller, Widget? child) {
                              return TextFormFieldWidget(
                                obscureText: controller.visibilityOff,
                                hintText: 'كلمة المرور',
                                suffixIcon: Icon(
                                  Icons.password,
                                  color: Colors.blueAccent,
                                ),
                                prefixIcon: IconButton(
                                  color: Colors.blueAccent,
                                  onPressed: () {
                                    context
                                        .read<LoginControllerProvider>()
                                        .toggleVisibility();
                                  },
                                  icon: Icon(
                                    controller.visibilityOff
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                ),
                              );
                            },
                      ),
                      SizedBox(height: 5),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return ForgetScreen();
                                },
                              ),
                            );
                          },
                          child: Text('هل نسيت كلمة المرور ؟'),
                        ),
                      ),
                      SizedBox(height: 34),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (BuildContext context) {
                                return MainScreen();
                              },
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          shadowColor: Colors.black,
                          elevation: 8,
                          backgroundColor: Color(0xffEEEEEE),
                          foregroundColor: Colors.blueAccent,
                          fixedSize: Size(229.16665649414062, 40),
                        ),
                        child: Text('تسجيل دخول'),
                      ),
                      SizedBox(height: 16),
                      GestureDetector(
                        onTap: () => Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (BuildContext context) {
                              return RegisterScreen();
                            },
                          ),
                        ),
                        child: RichText(
                          textDirection: TextDirection.rtl,
                          text: TextSpan(
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            children: [
                              const TextSpan(text: 'ليس لديك حساب ؟ '),
                              TextSpan(
                                text: 'إنشاء حساب',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
