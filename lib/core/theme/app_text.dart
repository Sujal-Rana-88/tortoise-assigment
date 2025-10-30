import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppText {
  static TextTheme textTheme(BuildContext context) =>
      GoogleFonts.interTextTheme(Theme.of(context).textTheme).copyWith(
        displaySmall: GoogleFonts.inter(
            fontWeight: FontWeight.w700, fontSize: 24, color: AppColors.black),
        headlineSmall: GoogleFonts.inter(
            fontWeight: FontWeight.w700, fontSize: 20, color: AppColors.black),
        titleMedium: GoogleFonts.inter(
            fontWeight: FontWeight.w600, fontSize: 16, color: AppColors.black),
        bodyMedium: GoogleFonts.inter(
            fontWeight: FontWeight.w500, fontSize: 14, color: AppColors.black),
        bodySmall: GoogleFonts.inter(
            fontWeight: FontWeight.w400, fontSize: 12, color: AppColors.grey),
      );
}
