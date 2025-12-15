import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/news.dart';

class NewsApi {
  static const String apiKey = "0d969bbdd3174bdda876d4cc83e4ff2e";

  Future<List<News>> fetchNews() async {
    final url = Uri.parse(
      "https://newsapi.org/v2/top-headlines?country=us&apiKey=$apiKey",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List articles = data['articles'];
      return articles.map((e) => News.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load news");
    }
  }
}

final newsApi = NewsApi();
