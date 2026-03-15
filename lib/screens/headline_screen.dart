import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/news_model.dart';
import 'news_detail_screen.dart';

class HeadlinesScreen extends StatefulWidget {
  @override
  _HeadlinesScreenState createState() => _HeadlinesScreenState();
}

class _HeadlinesScreenState extends State<HeadlinesScreen> {

  late Future<List<News>> news;

  @override
  void initState() {
    super.initState();
    news = ApiService.fetchNews();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Top Headlines"),
      ),

      body: FutureBuilder<List<News>>(
        future: news,
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final articles = snapshot.data!;

          return ListView.builder(
            itemCount: articles.length,
            itemBuilder: (context, index) {

              final article = articles[index];

              return ListTile(

                leading: article.image != ""
                    ? Image.network(
                        article.image,
                        width: 80,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Icon(Icons.image),
                      )
                    : Icon(Icons.image),

                title: Text(article.title),
                subtitle: Text(article.description),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          NewsDetailScreen(article: article),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}