import 'package:flutter/material.dart';
import '../models/news_model.dart';

class NewsDetailScreen extends StatelessWidget {

  final News article;

  NewsDetailScreen({required this.article});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("News Details")),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            if (article.image != "")
              Image.network(article.image),

            Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                article.title,
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold),
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(article.description),
            ),

            Padding(
              padding: EdgeInsets.all(16),
              child: Text(article.content),
            ),
          ],
        ),
      ),
    );
  }
}