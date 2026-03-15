import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import '../models/news_model.dart';

class ApiService {

  static String apiKey = "7aeb2dfe3c43405da61ad7a433c43678";

  static Future<List<News>> fetchNews() async {

    var box = Hive.box("newsBox");

    try {

      final response = await http.get(Uri.parse(
          "https://newsapi.org/v2/top-headlines?country=us&apiKey=$apiKey"));

      if (response.statusCode == 200) {

        final data = jsonDecode(response.body);
        box.put("news", data);

        List articles = data["articles"];

        return articles.map((e) => News.fromJson(e)).toList();
      }

    } catch (e) {}

    if (box.containsKey("news")) {
      final data = box.get("news");
      List articles = data["articles"];
      return articles.map((e) => News.fromJson(e)).toList();
    }

    return [];
  }
}