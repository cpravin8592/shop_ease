import 'package:ecommerce_app/domain/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final Widget child;
  final void Function()? onPressed;

  const CustomButton({required this.child, required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textWhite,
        padding: const .all(12),
        shape: RoundedRectangleBorder(borderRadius: .circular(24))
      ),
      onPressed: onPressed,
      child: child,
    );
  }
}
