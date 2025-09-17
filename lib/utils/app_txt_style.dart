import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTxtStyle {

  static TextStyle bold20Primary = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w800,
    color: AppColors.primaryColor,
  );

  static TextStyle bold20Black = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w800,
    color: AppColors.blackyColor,
  );
  static TextStyle bold20White= GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w800,
    color: AppColors.whiteColor,
  );

  static TextStyle medium16Gray = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w800,
    color: AppColors.grayColor,
  );
 static TextStyle regular14Gray = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.grayColor,
  );
 static TextStyle regular14Blue = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.blueAccent,
   decoration: TextDecoration.underline
  );

  static TextStyle medium16Black = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.blackyColor,
  );
  static TextStyle regular14Black = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.blackyColor,
  );
  static TextStyle medium16White = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.whiteColor,
  );
  static  TextStyle medium16Primary = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryColor,
  );
  static final TextStyle medium20Primary = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryColor,
  );

  static TextStyle regular14White = GoogleFonts.inter(
  fontSize: 14,
  fontWeight: FontWeight.w400,
  color: AppColors.whiteColor,
  );
  static TextStyle regular14Primary = GoogleFonts.inter(
  fontSize: 12,
  fontWeight: FontWeight.w400,
  color: AppColors.primaryColor,
  );
}
