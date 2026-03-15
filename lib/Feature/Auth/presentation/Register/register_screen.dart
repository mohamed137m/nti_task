import 'package:flutter/material.dart';
import 'package:project/Feature/Auth/presentation/Register/controller/register_controller.dart';
import 'package:project/Feature/Auth/presentation/login/login_screen.dart';
import 'package:project/constants/assets.dart';
import 'package:project/core/components/text_form_field_widget.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => RegisterController(),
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
                      SizedBox(height: 40),
                      TextFormFieldWidget(
                        hintText: 'الاسم الكامل',
                        suffixIcon: Icon(
                          Icons.person,
                          color: Colors.blueAccent,
                        ),
                      ),
                      SizedBox(height: 20),
                      TextFormFieldWidget(
                        hintText: 'البريد الإلكتروني',
                        suffixIcon: Icon(Icons.email, color: Colors.blueAccent),
                      ),
                      SizedBox(height: 20),
                      TextFormFieldWidget(
                        hintText: 'رقم الموبايل مع رمز الدولة بدون (+)',
                        suffixIcon: Icon(
                          Icons.phone_outlined,
                          color: Colors.blueAccent,
                        ),
                      ),
                      SizedBox(height: 20),
                      Consumer<RegisterController>(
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
                                        .read<RegisterController>()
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
                      SizedBox(height: 16),
                      Row(
                        textDirection: TextDirection.rtl,
                        children: [
                          Consumer<RegisterController>(
                            builder: (context, controller, child) {
                              return Checkbox(
                                activeColor: Colors.green,
                                checkColor: Colors.white,
                                focusColor: Colors.white,
                                value: controller.value,
                                onChanged: (value) {
                                  context
                                      .read<RegisterController>()
                                      .toggleCheckBox();
                                },
                              );
                            },
                          ),
                          RichText(
                            textDirection: TextDirection.rtl,
                            text: TextSpan(
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                              children: [
                                const TextSpan(text: 'أوافق علي '),
                                TextSpan(
                                  text: 'الشروط والاحكام',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 34),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          shadowColor: Colors.black,
                          elevation: 8,
                          backgroundColor: Color(0xffEEEEEE),
                          foregroundColor: Colors.blueAccent,
                          fixedSize: Size(229.16665649414062, 40),
                        ),
                        child: Text('إنشاء حساب'),
                      ),
                      SizedBox(height: 16),
                      GestureDetector(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (BuildContext context) {
                              return LoginScreen();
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
                              const TextSpan(text: 'لديك حساب ؟ '),
                              TextSpan(
                                text: ' تسجيل دخول',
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
