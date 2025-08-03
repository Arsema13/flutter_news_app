import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/news_service.dart'; // ✅ MAKE SURE THIS IS CORRECT

class NewsProvider extends ChangeNotifier {
  final NewsService _newsService = NewsService();

  List<Article> _articles = [];
  List<Article> get articles => _articles;

  List<Article> _bookmarkedArticles = [];
  List<Article> get bookmarkedArticles => _bookmarkedArticles;

  String _category = 'general';
  String get category => _category;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _error = '';
  String get error => _error;

  Future<void> fetchNews() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final fetchedArticles = await _newsService.fetchTopHeadlines(
        category: _category,
        country: 'us',
      );
      _articles = fetchedArticles;
    } catch (e) {
      _error = 'Failed to fetch articles: $e';
    }

    _isLoading = false;
    notifyListeners();
  }

  void changeCategory(String newCategory) {
    _category = newCategory;
    fetchNews();
  }

  Future<void> refreshNews() async {
    await fetchNews();
  }

  void toggleBookmark(Article article) {
    if (isBookmarked(article)) {
      _bookmarkedArticles.removeWhere((a) => a.url == article.url);
    } else {
      _bookmarkedArticles.add(article);
    }
    notifyListeners();
  }

  bool isBookmarked(Article article) {
    return _bookmarkedArticles.any((a) => a.url == article.url);
  }
}
