class TeslaArticlesModel
{
 List<dynamic> teslaarticlemodel;

 TeslaArticlesModel({required this.teslaarticlemodel});
 factory TeslaArticlesModel.fromjson(Map<String , dynamic>json)
 {
     return TeslaArticlesModel(teslaarticlemodel: json["articles"]);
 }

}

