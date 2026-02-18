import 'package:flutter/material.dart';
import 'package:pollo_app/core/sources/images_app.dart';
import 'package:pollo_app/core/widgets/custom_text.dart';
import 'package:pollo_app/features/auth/views/virify_send_opt_view.dart';

import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_from_filed.dart';
import 'login_view.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  bool isPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  CustomText(
                    text: 'Sign up',
                    color: const Color(0xffC20167),
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                  const SizedBox(height: 5),
                  CustomText(
                    text: 'Register with your valid email address  ',
                    color: const Color(0xff544F4F),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  const SizedBox(height: 20),
                  CustomText(
                    text: 'Name',
                    color: const Color(0xff544F4F),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  const SizedBox(height: 5),
                  CustomTextFromFiled(
                    hintText: 'Enter Your Email',
                    textInputType: TextInputType.emailAddress,
                    suffixIcon: const Icon(
                      Icons.person,
                      color: Color(0xffC20167),
                    ),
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
                    suffixIcon: const Icon(
                      Icons.email,
                      color: Color(0xffC20167),
                    ),
                  ),
                  const SizedBox(height: 20),
                  CustomText(
                    text: 'Phone',
                    color: const Color(0xff544F4F),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  const SizedBox(height: 5),
                  CustomTextFromFiled(
                    hintText: 'Enter Your Number',
                    textInputType: TextInputType.phone,
                    suffixIcon: const Icon(
                      Icons.phone,
                      color: Color(0xffC20167),
                    ),
                  ),
                  const SizedBox(height: 20),
                  CustomText(
                    text: 'Password',
                    color: const Color(0xff544F4F),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  CustomTextFromFiled(
                    hintText: 'Enter Your Password',
                    textInputType: TextInputType.visiblePassword,
                    obscureText: isPassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        isPassword
                            ? Icons.visibility_off
                            : Icons.remove_red_eye,
                        color: const Color(0xffC20167),
                      ),
                      onPressed: () {
                        setState(() {
                          isPassword = !isPassword;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  CustomText(
                    text: 'Confirm Password',
                    color: const Color(0xff544F4F),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  CustomTextFromFiled(
                    hintText: 'Confirm Password',
                    textInputType: TextInputType.visiblePassword,
                    obscureText: isPassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        isPassword
                            ? Icons.visibility_off
                            : Icons.remove_red_eye,
                        color: const Color(0xffC20167),
                      ),
                      onPressed: () {
                        setState(() {
                          isPassword = !isPassword;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
            Center(
              child: CustomButton(
                width: 246,
                height: 48,
                text: 'Sign Up',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const VerifySendOtpView(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(
                  text: 'Already have an account?',
                  color: const Color(0xff544F4F),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                const SizedBox(width: 5),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginView(),
                      ),
                    );
                  },
                  child: CustomText(
                    text: 'Sign in',
                    color: const Color(0xffC20167),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Center(
              child: CustomText(
                text: 'Sign in with ',
                color: const Color(0xff544F4F),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.white10, width: 3),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withValues(alpha: 0.5),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Image.asset(
                        ImagesApp.googleImage,
                        width: 40,
                        height: 40,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.white10, width: 3),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withValues(alpha: 0.5),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Image.asset(
                        ImagesApp.facebookImage,
                        width: 40,
                        height: 40,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
