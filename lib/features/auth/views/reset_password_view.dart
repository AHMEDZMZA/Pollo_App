import 'package:flutter/material.dart';
import '../../../core/sources/images_app.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/widgets/custom_text_from_filed.dart';
import 'login_view.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

bool isPassword = true;

class _ResetPasswordViewState extends State<ResetPasswordView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Image.asset(
                ImagesApp.rectangleImage,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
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
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Reset Password',
                      color: Color(0xFF0F0F0F),
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                    const SizedBox(height: 20),
                    CustomText(
                      text:
                          'Your new password must be different from previously used password',
                      color: Color(0xFF544F4F),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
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
                      isPassword ? Icons.visibility_off : Icons.remove_red_eye,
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
                      isPassword ? Icons.visibility_off : Icons.remove_red_eye,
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
                Center(
                  child: CustomButton(
                    width: 246,
                    height: 48,
                    text: 'Continue',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginView(),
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
