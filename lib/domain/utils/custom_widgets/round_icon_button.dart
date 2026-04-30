import 'package:ecommerce_app/domain/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class RoundIconButton extends StatelessWidget {
  final HugeIcon icon;
  final Color? backgroundColor;
  final void Function()? onPressed;

  const RoundIconButton({
    required this.icon,
    required this.onPressed,
    this.backgroundColor=AppColors.inputFill,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      style: IconButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: AppColors.textPrimary,
      ),
      onPressed: onPressed,
      icon: icon,
    );
  }
}
