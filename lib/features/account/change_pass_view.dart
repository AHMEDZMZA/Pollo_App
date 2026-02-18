import 'package:flutter/material.dart';
import 'package:pollo_app/core/widgets/custom_button.dart';

import '../../core/widgets/custom_text.dart';
import '../../core/widgets/custom_text_from_filed.dart';

class ChangePassView extends StatefulWidget {
  const ChangePassView({super.key});

  @override
  State<ChangePassView> createState() => _ChangePassViewState();
}

class _ChangePassViewState extends State<ChangePassView> {
  bool isPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Change Password'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: 'Current Password',
              color: const Color(0xff544F4F),
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            const SizedBox(height: 5),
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
            SizedBox(height: 15),
            CustomText(
              text: 'New Password',
              color: const Color(0xff544F4F),
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            const SizedBox(height: 5),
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
            SizedBox(height: 15),
            CustomText(
              text: 'Confirm Password',
              color: const Color(0xff544F4F),
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            const SizedBox(height: 5),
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
            const SizedBox(height: 15),
            CustomButton(
              text: 'Save Password',
              onPressed: () {},
              width: double.infinity,
              height: 60,
            ),
          ],
        ),
      ),
    );
  }
}
