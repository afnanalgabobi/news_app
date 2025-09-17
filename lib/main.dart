import 'package:flutter/material.dart';
import 'package:news_app/providers/app_language_provider.dart';
import 'package:news_app/providers/app_theme_provider.dart';
import 'package:news_app/ui/home/categories_details/news/news_details.dart';
import 'package:news_app/ui/home/home_screen.dart';
import 'package:news_app/ui/search/search_news.dart';
import 'package:news_app/utils/app_routes.dart';
import 'package:news_app/utils/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main()  {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AppLanguageProvider()),
        ChangeNotifierProvider(create: (context) => AppThemeProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var appLanguage = Provider.of<AppLanguageProvider>(context);

    return Consumer<AppThemeProvider>(
      builder: (BuildContext context, settings, _) {
        return MaterialApp(
          title: 'News app',

          initialRoute: AppRoutes.homeRouteName,
          routes: {
            AppRoutes.homeRouteName: (context) => HomeScreen(),
            AppRoutes.searchNewsRouteName:(context)=> SearchNews(),
            AppRoutes.newsDetailsRouteName:(context)=> NewsDetails(),
          },
          localizationsDelegates: [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          locale: appLanguage.locale,
          supportedLocales: [
            Locale('en'), // English
            Locale('es'), // Spanish
          ],
          color: ColorScheme.of(context).primary,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: settings.themeMode == 'light' ? ThemeMode.light: ThemeMode.dark,
        );
      },
    );
  }
}
