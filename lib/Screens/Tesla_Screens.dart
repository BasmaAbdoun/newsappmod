import 'package:flutter/material.dart';
import 'package:newsapp/Providers/Tesla_provider.dart';
import 'package:provider/provider.dart';
import '../Widgets/CutomTextWidget.dart';

class TeslaScreen extends StatelessWidget {
  const TeslaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Consumer<TeslaArticleProvider>(
        builder: (context, teslaArticlesProvider, child) {
          var teslaArticlesobject = teslaArticlesProvider.teslaArticlesModel;
          if (teslaArticlesobject == null) {
            teslaArticlesProvider.getTeslaArticleProvider();
            return CircularProgressIndicator();
          } else {
            return ListView.builder(
              itemBuilder: (context, index) {
                return CutomTextWidget(
                    title: teslaArticlesobject.teslaarticlemodel[index]["title"],
                    description: teslaArticlesobject.teslaarticlemodel[index]
                    ["description"],
                    image: teslaArticlesobject.teslaarticlemodel[index]
                    ["urlToImage"]??"No Image");
              },
              itemCount: teslaArticlesobject.teslaarticlemodel.length,
            );
          }
        },
      ),
    );
  }
}
