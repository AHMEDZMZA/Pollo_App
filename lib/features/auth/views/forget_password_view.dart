import 'package:flutter/material.dart';
import 'package:pollo_app/core/widgets/custom_text.dart';
import 'package:pollo_app/features/auth/views/reset_password_view.dart';

import '../../../core/sources/images_app.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_from_filed.dart';

class ForgetPasswordView extends StatelessWidget {
  const ForgetPasswordView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Image.asset(ImagesApp.rectangleImage),
              Positioned(
                top: 40,
                left: 20,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: 'Forget Password?',
                  color: Color(0xFF0F0F0F),
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
                const SizedBox(height: 20),
                CustomText(
                  text:
                      'Don’t worry! it occurs. please enter the email address linked with your account.',
                  color: Color(0xFF544F4F),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                const SizedBox(height: 20),
                CustomText(
                  text: 'Email',
                  color: const Color(0xff544F4F),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                const SizedBox(height: 5),
                CustomTextFromFiled(
                  hintText: 'Enter Your Email',
                  textInputType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 20),
                Center(
                  child: CustomButton(
                    width: 246,
                    height: 48,
                    text: 'Send Code',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ResetPasswordView(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
