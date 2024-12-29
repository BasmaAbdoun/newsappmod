import 'package:dio/dio.dart';
import 'package:newsapp/Models/News_Model.dart';

class TeslaServices {
  static Dio dio = Dio();
  static getTeslaArticle() async {
    try {
      Response response = await dio.get(
          "https://newsapi.org/v2/top-headlines?sources=techcrunch&apiKey=6d53c45618a749ecb775acd592d979eb");
      if (response.statusCode == 200)
        return TeslaArticlesModel.fromjson(response.data);
      else {
        throw Exception("There is an Error");
      }
    } catch (error) {
      throw Exception("The Error is $error");
    }
  }
}
