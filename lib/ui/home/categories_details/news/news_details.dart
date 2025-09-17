import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_txt_style.dart';

import '../../../../model/NewsResponse.dart';

class NewsDetails extends StatelessWidget {
  NewsDetails({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    News news = ModalRoute.of(context)!.settings.arguments as News;
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding:  EdgeInsets.symmetric(horizontal: width * 0.04, vertical: height * 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: height * 0.02,
            children: [
              Text(
                news.title.toString(),
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              Text(
                news.source!.name.toString() ?? '',
                style: AppTxtStyle.regular14Gray,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  Text('by', style: AppTxtStyle.regular14Gray),
                  Expanded(
                    child: Text(
                      news.author.toString(),
                      style: AppTxtStyle.regular14Blue,
                    ),
                  ),
                ],
              ),
              Text(news.publishedAt.toString(), style: AppTxtStyle.regular14Gray),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Icon(Icons.facebook, color: Theme.of(context).dividerColor),
                  Icon(
                    Icons.email_outlined,
                    color: Theme.of(context).dividerColor,
                  ),
                  Icon(
                    Icons.link_outlined,
                    color: Theme.of(context).dividerColor,
                  ),
                ],
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Stack(
                    alignment:Alignment.center,
                    children:[ Image.network(news.urlToImage.toString()),
                Icon(Icons.play_circle , color: Colors.black87,size: height * 0.12,)]),
              ),
              Text(
                news.source!.name.toString(),
                style: Theme.of(context).textTheme.labelMedium,
              ),
              Divider(color: AppColors.grayColor),
              Text(
                news.description.toString(),
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
