import 'package:flutter/material.dart';
import 'ArticleDetailsScreen.dart';

class CutomTextWidget extends StatelessWidget {
  final String image;
  final String title;
  final String description;

  CutomTextWidget({
    required this.image,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ArticleDetailScreen(
              title: title,
              description: description,
              image: image,
            ),
          ),
        );
      },
      child: Column(
        children: [
          Image.network(image),
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
          ),
          Text(description),
        ],
      ),
    );
  }
}
