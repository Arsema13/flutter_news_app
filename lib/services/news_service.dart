import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/article.dart';

class NewsService {
  final String _baseUrl = 'https://newsapi.org/v2/top-headlines';

  Future<List<Article>> fetchTopHeadlines({
    String country = 'us',
    String category = 'general',
  }) async {
    final String? apiKey = dotenv.env['NEWS_API_KEY'];
    final Uri url = Uri.parse(
      '$_baseUrl?country=$country&category=$category&apiKey=$apiKey',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List articles = data['articles'];
      return articles.map((json) => Article.fromJson(json)).toList();
    } else {
      throw Exception(
        'Error fetching news: ${response.statusCode} - ${response.reasonPhrase}',
      );
    }
  }
}
