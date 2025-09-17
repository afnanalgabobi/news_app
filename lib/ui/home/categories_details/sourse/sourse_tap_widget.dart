import 'package:flutter/material.dart';
import 'package:news_app/model/SourceResponse.dart';
import 'package:news_app/ui/home/categories_details/sourse/source_name.dart';
import 'package:news_app/utils/app_colors.dart';

import '../news/news_widget.dart';

class SourceTabWidget extends StatefulWidget {
  List<Source> sourcesList;

  SourceTabWidget({super.key, required this.sourcesList});

  @override
  State<SourceTabWidget> createState() => _SourceTabWidgetState();
}

class _SourceTabWidgetState extends State<SourceTabWidget> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return DefaultTabController(
      length: widget.sourcesList.length,
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: width * 0.04),
        child: Column(
          children: [
            TabBar(
              onTap: (index) {
                selectedIndex = index;
                setState(() {
                  print(selectedIndex);
                });
              },
              isScrollable: true,
              indicatorColor: Theme.of(context).dividerColor,
              labelPadding: EdgeInsets.symmetric(horizontal: width * 0.02),
              dividerColor: AppColors.tansparentColor,
              tabAlignment: TabAlignment.start,
              tabs: widget.sourcesList.map((source) {
                return SourceName(
                  source: source,
                  isSelected: selectedIndex == widget.sourcesList.indexOf(source),
                );
              }).toList(),
            ),
            SizedBox(height: height * 0.02),
            NewsWidget(source: widget.sourcesList[selectedIndex]),
          ],
        ),
      ),
    );
  }
}
