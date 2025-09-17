import 'package:flutter/material.dart';
import 'package:news_app/providers/app_theme_provider.dart';
import 'package:news_app/ui/home/category_fragment/category_fragment.dart';
import 'package:news_app/ui/home/widgets/drawer.dart';
import 'package:news_app/utils/app_routes.dart';
import 'package:provider/provider.dart';
import '../../model/category_model.dart';
import 'categories_details/categories_details.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    var themeProvider=Provider.of<AppThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(selectedCategory == null?
        'home'
             :selectedCategory!.title,
            style: Theme.of(context).textTheme.headlineLarge),
        actions: [
          InkWell(
              onTap: (){
                Navigator.of(context).pushNamed(AppRoutes.searchNewsRouteName);

              },
              child: Icon(Icons.search_outlined),),
          SizedBox(width: 16,)
        ],
      ),
      drawer: AppDrawer(onDrawerItemClick: onDrawerItemClick,),
      body:  selectedCategory == null?
      CategoryFragment(onCategoryItemClick: onCategoryItemClick,):
      CategoryDetails(category: selectedCategory!,),

    );
  }
  Category? selectedCategory;
  void onCategoryItemClick(Category newSelectedCategory){
    selectedCategory = newSelectedCategory;
    setState(() {

    });

  }

  void onDrawerItemClick(){
    selectedCategory=null;
    Navigator.pop(context);
    setState(() {

    });

  }
}
