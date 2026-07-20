import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primaryGreen = Color.fromRGBO(157, 217, 189, 1);
  static const Color pinkBadge = Color(0xFFFF5A8A);
  static const Color orangeBadge = Color(0xFFFF7A2F);
  static const Color discountGreen = Color(0xFF2ECC71);
  static const Color background = Colors.white;
  static const Color darkBackground = Color(0xFF121212);
  static const Color textDark = Color(0xFF1A1A1A);
  static const Color textGrey = Color(0xFF8A8A8A);
  static const Color divider = Color(0xFFEDEDED);

  static const Gradient pinkBadgeGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFFFF7E6B), Color(0xFFD6337A)],
  );
  static const Gradient orangeBadgeGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFFFFA53F), Color(0xFFFF5F2F)],
  );

  static const Color captionCardBg = Color(0x63313131);
}

class AppTextStyles {
  AppTextStyles._();

  static const TextStyle brand = TextStyle(
    fontWeight: FontWeight.w700,
    fontSize: 16,
    letterSpacing: 1.2,
    color: AppColors.textDark,
  );

  static const TextStyle tabActive = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 13,
    color: AppColors.primaryGreen,
  );

  static const TextStyle tabInactive = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 13,
    color: AppColors.textGrey,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: 'Oriflame Sans 2.0',
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 1.0,
    letterSpacing: 0,
    color: Colors.white,
  );

  static const TextStyle productName = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.textDark,
  );

  static const TextStyle productPrice = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
  );
}
