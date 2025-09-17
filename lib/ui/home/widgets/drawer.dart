import 'package:flutter/material.dart';
import 'package:news_app/utils/app_txt_style.dart';
import 'package:provider/provider.dart';
import '../../../l10n/app_localizations.dart';
import '../../../providers/app_language_provider.dart';
import '../../../providers/app_theme_provider.dart';
import '../../../utils/app_assets.dart';
import '../../../utils/app_colors.dart';

class AppDrawer extends StatelessWidget {
  String selectedLanguage = '';
  VoidCallback onDrawerItemClick;
  AppDrawer({super.key, required this.onDrawerItemClick});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    return Drawer(
      backgroundColor: AppColors.blackyColor,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: AppColors.whiteColor),
            child: Center(
              child: Text('news app', style: AppTxtStyle.bold20Black),
            ),
          ),
          InkWell(
            onTap: () {
              onDrawerItemClick();
            },
            child: ListTile(
              leading:Icon(Icons.home),
              title: Text('go to home', style: AppTxtStyle.bold20White),
            ),
          ),
          Divider(
            color: AppColors.whiteColor,
            indent: width * .07,
            endIndent: width * .07,
          ),
          ListTile(
            leading: Icon(Icons.sunny),
            title: Text('Theme', style: AppTxtStyle.bold20White),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: width * 0.05),
            padding: EdgeInsets.symmetric(horizontal: width * 0.03),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.whiteColor),
              borderRadius: BorderRadius.circular(16),
            ),
            child: DropdownButton<String>(
              value: themeProvider.themeMode == 'dark' ? 'dark' : 'light',
              underline: SizedBox(),
              isExpanded: true,
              iconEnabledColor: AppColors.whiteColor,
              disabledHint: themeProvider.themeMode == 'dark'
                  ? Text('dark', style: AppTxtStyle.medium16White)
                  : Text('light', style: AppTxtStyle.medium16White),
              dropdownColor: AppColors.blackyColor,
              items: <String>['dark', 'light'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value, style: AppTxtStyle.medium16White),
                );
              }).toList(),
              onChanged: (value) {
                if (value == 'dark') {
                  themeProvider.changeTheme('dark');
                } else {
                  themeProvider.changeTheme('light');
                }
              },
            ),
          ),
          SizedBox(height: height * .02),
          Divider(
            color: AppColors.whiteColor,
            indent: width * .07,
            endIndent: width * .07,
          ),
          ListTile(
            leading: Icon(Icons.language_sharp),
            title: Text('language', style: AppTxtStyle.bold20White),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: width * 0.05),
            padding: EdgeInsets.symmetric(horizontal: width * 0.03),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.whiteColor),
              borderRadius: BorderRadius.circular(16),
            ),
            child: DropdownButton<String>(
              value: selectedLanguage == 'en' ? 'english' : 'arabic',
              disabledHint: selectedLanguage == 'en'
                  ? Text('english', style: AppTxtStyle.medium16White)
                  : Text('arabic', style: AppTxtStyle.medium16White),
              underline: SizedBox(),
              dropdownColor: AppColors.blackyColor,
              isExpanded: true,
              iconEnabledColor: AppColors.whiteColor,
              items: <String>['english', 'arabic'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value, style: AppTxtStyle.medium16White),
                );
              }).toList(),
              onChanged: (value) {
                if (value == 'english') {
                  languageProvider.changeLanguage('en');
                } else {
                  languageProvider.changeLanguage('ar');
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
