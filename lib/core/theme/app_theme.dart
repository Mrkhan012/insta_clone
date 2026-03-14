
import 'package:flutter/material.dart';

class AppColors {
  static const Color black = Colors.black;
  static const Color white = Colors.white;
  static const Color grey = Color(0xFF262626);
  static const Color lightGrey = Color(0xFFA8A8A8);
  static const Color blue = Color(0xFF0095F6);
  static const Color storyGradientStart = Color(0xFFFBAA47);
  static const Color storyGradientEnd = Color(0xFFD91A46);
}

class AppTextStyles {
  static const TextStyle username = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );
  
  static const TextStyle caption = TextStyle(
    fontSize: 14,
    color: AppColors.white,
  );

  static const TextStyle secondary = TextStyle(
    fontSize: 12,
    color: AppColors.lightGrey,
  );
}
