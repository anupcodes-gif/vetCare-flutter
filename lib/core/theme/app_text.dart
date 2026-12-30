import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

class AppText {
  AppText._();

  static TextStyle get h1 => GoogleFonts.nunito(
    fontSize: 28,
    fontWeight: FontWeight.w800,
    color: AppColors.text,
    height: 1.2,
  );

  static TextStyle get h2 => GoogleFonts.nunito(
    fontSize: 19,
    fontWeight: FontWeight.w800,
    color: AppColors.text,
  );

  static TextStyle get h3 => GoogleFonts.nunito(
    fontSize: 15.5,
    fontWeight: FontWeight.w700,
    color: AppColors.text,
  );

  static TextStyle get body => GoogleFonts.nunito(
    fontSize: 14.5,
    fontWeight: FontWeight.w500,
    color: AppColors.textLight,
    height: 1.5,
  );

  static TextStyle get bodyDark => GoogleFonts.nunito(
    fontSize: 14.5,
    fontWeight: FontWeight.w700,
    color: AppColors.text,
  );

  static TextStyle get small => GoogleFonts.nunito(
    fontSize: 12.5,
    fontWeight: FontWeight.w600,
    color: AppColors.textLight,
  );

  static TextStyle get button => GoogleFonts.nunito(
    fontSize: 16.5,
    fontWeight: FontWeight.w800,
    color: Colors.white,
  );
}
