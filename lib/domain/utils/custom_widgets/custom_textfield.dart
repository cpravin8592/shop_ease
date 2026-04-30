import 'package:ecommerce_app/domain/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final Widget? prefixIcon, suffixIcon;
  final bool obscureText;

  const CustomTextField({
    required this.hintText,
    required this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscureText,
      style: TextStyle(fontSize: 18),
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: .circular(12),
          borderSide: .none,
        ),
        contentPadding: const .all(16),
        fillColor: AppColors.inputFill,
        filled: true,
        hintText: hintText,
        prefixIcon: prefixIcon,
        prefixIconConstraints: BoxConstraints(minWidth: 48, minHeight: 28),
        suffixIcon: suffixIcon,
        suffixIconConstraints: BoxConstraints(minWidth: 48, minHeight: 28),
      ),
    );
  }
}
