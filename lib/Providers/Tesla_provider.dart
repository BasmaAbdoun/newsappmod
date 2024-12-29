import 'package:flutter/material.dart';
import 'package:newsapp/Models/News_Model.dart';
import 'package:newsapp/Services/Tesla_Services.dart';

class TeslaArticleProvider extends ChangeNotifier
{
  TeslaArticlesModel? teslaArticlesModel;
  getTeslaArticleProvider()async
  {
    teslaArticlesModel = await TeslaServices.getTeslaArticle();
    notifyListeners();
  }
}
