import 'package:flutter/material.dart';

import '../../constants/app_constants.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double? fontSize, letterSpacing;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final Color? color;
  final int maxLines;

  const CustomText({
    required this.text,
    this.fontSize = 14,
    this.fontWeight = .w400,
    this.letterSpacing = 0.7,
    this.textAlign = .start,
    this.overflow,
    this.color = Colors.black,
    this.maxLines = 1,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        fontFamily: AppConstants.poppins,
        fontSize: fontSize,
        fontWeight: fontWeight,
        letterSpacing: letterSpacing,
        overflow: overflow,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
    );
  }
}
