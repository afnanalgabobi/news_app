import 'package:flutter/material.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_txt_style.dart';

class AppTheme{
  static final ThemeData lightTheme=ThemeData(
      primaryColor: AppColors.whiteColor,
      dividerColor: AppColors.blackyColor,
      scaffoldBackgroundColor: AppColors.whiteColor,
      appBarTheme: AppBarTheme(
          backgroundColor: AppColors.whiteColor,
          iconTheme: IconThemeData(color: AppColors.blackyColor),
          centerTitle: true
      ),
      textTheme: TextTheme(
        labelLarge: AppTxtStyle.bold20Black,
        labelMedium: AppTxtStyle.medium16Black,
        bodyLarge: AppTxtStyle.medium16White,
        labelSmall: AppTxtStyle.medium16Gray,
        headlineLarge: AppTxtStyle.bold20Black,
        headlineMedium:AppTxtStyle.bold20Black,
        bodyMedium: AppTxtStyle.medium16White,
      ));

  static final ThemeData darkTheme=ThemeData(
      primaryColor: AppColors.blackyColor,
      dividerColor: AppColors.whiteColor,
      scaffoldBackgroundColor: AppColors.blackyColor,
      appBarTheme: AppBarTheme(
          backgroundColor: AppColors.blackyColor,
          iconTheme: IconThemeData(color: AppColors.whiteColor),
          centerTitle: true
      ),
      textTheme: TextTheme(
        labelLarge: AppTxtStyle.bold20White,
        labelMedium: AppTxtStyle.medium16White,
        bodyLarge: AppTxtStyle.medium16Black,
        labelSmall: AppTxtStyle.medium16Gray,
        headlineLarge: AppTxtStyle.medium16White,
        headlineMedium:AppTxtStyle.bold20White,
        bodyMedium: AppTxtStyle.bold20Black,
      ));
}