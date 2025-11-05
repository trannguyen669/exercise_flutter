import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class NewsService {
  // Thay YOUR_API_KEY bằng API key từ newsapi.org
  static const String _apiKey = 'f2f4bacbfc2040bf98fe7ec1f21ab11f';
  static const String _baseUrl = 'https://newsapi.org/v2';

  // Fetch top headlines
  Future<List<Article>> getTopHeadlines({
    String country = 'us',
    String? category,
  }) async {
    try {
      final url = category != null
          ? '$_baseUrl/top-headlines?country=$country&category=$category&apiKey=$_apiKey'
          : '$_baseUrl/top-headlines?country=$country&apiKey=$_apiKey';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List articles = data['articles'];
        return articles.map((json) => Article.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load news: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching news: $e');
    }
  }

  // Search news
  Future<List<Article>> searchNews(String query) async {
    try {
      final url =
          '$_baseUrl/everything?q=$query&apiKey=$_apiKey&sortBy=publishedAt';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List articles = data['articles'];
        return articles.map((json) => Article.fromJson(json)).toList();
      } else {
        throw Exception('Failed to search news: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error searching news: $e');
    }
  }
}
