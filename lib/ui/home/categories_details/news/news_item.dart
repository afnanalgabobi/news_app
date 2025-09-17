import 'package:flutter/material.dart';
import 'package:news_app/utils/app_routes.dart';
import 'package:news_app/utils/app_txt_style.dart';
import '../../../../model/NewsResponse.dart';

class NewsItem extends StatelessWidget {
  News news;
   NewsItem({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.newsDetailsRouteName,
          arguments: news,
        );
      },
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: Theme.of(context).dividerColor, width: 1),
        ),
        child: Column(
          spacing: height * 0.02,
          children: [
            Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Image.network(news.urlToImage ?? ''),
            ),

            Text(
              news.title ?? '',
              style: Theme.of(context).textTheme.labelMedium,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: Text(
                    news.author ?? '',
                    style: AppTxtStyle.regular14Gray,
                  ),
                ),
                Text(
                  news.publishedAt!.substring(0, 10),
                  style: AppTxtStyle.regular14Gray,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
