import 'package:flutter/material.dart';
import 'package:news_app/ui/home/category_fragment/widgets/category_item.dart';

import '../../../model/category_model.dart';

typedef OnCategoryItemClick=void Function(Category);
class CategoryFragment extends StatelessWidget {
  List<Category>categoriesList=[];
  OnCategoryItemClick onCategoryItemClick;
  CategoryFragment({super.key, required this.onCategoryItemClick});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    categoriesList = Category.getCategoriseList(context);

    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: width*0.04,
          vertical: height * 0.02),
      child: Column(
        spacing: height * 0.02,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('good morning\n'
              'here is some news for you',
            style: Theme.of(context).textTheme.headlineMedium,),
          Expanded(
            child: ListView.separated(itemBuilder: (context, index) {
              return InkWell(
                  onTap: (){
                    onCategoryItemClick(categoriesList[index]);
                  },
                  child: CategoryItem(category: categoriesList[index],index: index,));
            },
                separatorBuilder: (context, index) => SizedBox(height: height*0.01,),
                itemCount: categoriesList.length),
          )
        ],
      ),
    );
  }
}