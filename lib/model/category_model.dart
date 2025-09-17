import 'package:flutter/cupertino.dart';
import 'package:news_app/utils/app_assets.dart';

import '../l10n/app_localizations.dart';

class Category{
  String id;
  String title;
  String image;

  Category({required this.id, required this.title, required this.image});

  static List<Category> getCategoriseList(BuildContext context){
    return [
      Category(id: 'general',
          title:'general',
          image: AppAssets.generalLightImage),
      Category(id: 'business',
          title:'business',
          image:AppAssets.businessLightImage),
      Category(id: 'sports',
          title:'sports',
          image: AppAssets.sportsLightImage),
      Category(id: 'technology',
          title:'technology',
          image: AppAssets.technologyLightImage),
      Category(id: 'entertainment',
          title:'entertainment',
          image: AppAssets.entertainmentLightImage),
      Category(id: 'health',
          title:'health',
          image:AppAssets.healthLightImage),
      Category(id: 'science',
          title: 'science',
          image: AppAssets.scienceLightImage)
    ];
  }
}