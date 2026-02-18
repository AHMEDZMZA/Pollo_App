import 'package:flutter/material.dart';

class CustomTextFromFiled extends StatelessWidget {
  const CustomTextFromFiled({
    super.key,
    required this.hintText,
    this.obscureText,
    required this.textInputType,
    this.onSaved,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
  });

  final String? hintText;
  final bool? obscureText;
  final TextInputType textInputType;
  final FormFieldSetter<String>? onSaved;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText ?? false,
      keyboardType: textInputType,
      onSaved: onSaved,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter some text';
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: hintText,
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.0),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Color(0xFFE6E9E9),
      ),
      style: TextStyle(fontSize: 16.0, color: Color(0xFF0C0D0D)),
    );
  }
}
