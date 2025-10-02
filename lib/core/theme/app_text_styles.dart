import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  // ✅ Headings
  static TextStyle headingLarge = GoogleFonts.dmSans(
    fontSize: 30,
    fontWeight: FontWeight.w500,
    color: AppColors.primary,
  );

  static TextStyle headingMedium = GoogleFonts.dmSans(
    fontSize: 25,
    fontWeight: FontWeight.bold,
    color: AppColors.light,
  );

  static TextStyle headingSmall = GoogleFonts.dmSans(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: AppColors.light,
  );

  // ✅ Subtitles
  static TextStyle subtitle = GoogleFonts.dmSans(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.light,
  );

  static TextStyle subtitleLight = GoogleFonts.dmSans(
    fontSize: 15,
    fontWeight: FontWeight.w300,
    color: AppColors.light,
  );

  // ✅ Body Text
  static TextStyle body = GoogleFonts.dmSans(
    fontSize: 12,
    fontWeight: FontWeight.w300,
    color: AppColors.light,
  );

  static TextStyle bodyPrimary = GoogleFonts.dmSans(
    fontSize: 12,
    fontWeight: FontWeight.w300,
    color: AppColors.primary,
    decoration: TextDecoration.underline,
  );

  static TextStyle bodySecondary = GoogleFonts.dmSans(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondry,
  );

  // ✅ Input Field
  static TextStyle input = GoogleFonts.dmSans(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: AppColors.light,
  );

  static TextStyle inputLabel = GoogleFonts.dmSans(
    fontSize: 15,
    fontWeight: FontWeight.w300,
    color: AppColors.light,
  );

  // ✅ Custom Inter font (for Worker etc.)
  static TextStyle interMedium = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.light,
  );
}
