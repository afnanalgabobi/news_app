import 'package:flutter/material.dart';
import 'package:news_app/model/SourceResponse.dart';

import '../../../../api/api_managar.dart';

class SourcesViewModel extends ChangeNotifier{

  List<Source>?sourcesList;
  String? errorMessage;

  void getSources(String categoryId)async{
    sourcesList=null;
    errorMessage=null;
    notifyListeners();
    try{
      var response= await ApiManager.getSources(categoryId);
      if(response?.status=='error'){
        errorMessage=response!.message!;

      }else{
        sourcesList= response!.sources!;
      }
    }catch(e){
      errorMessage=e.toString();
    }
    notifyListeners();
  }

}