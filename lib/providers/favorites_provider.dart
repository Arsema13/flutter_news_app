import 'package:flutter/material.dart';
import '../models/article.dart';

class FavoritesProvider with ChangeNotifier {
  final List<Article> _bookmarked = [];

  List<Article> get bookmarks => _bookmarked;

  void toggleBookmark(Article article) {
    if (_bookmarked.contains(article)) {
      _bookmarked.remove(article);
      article.isBookmarked = false;
    } else {
      _bookmarked.add(article);
      article.isBookmarked = true;
    }
    notifyListeners();
  }

  bool isBookmarked(Article article) {
    return _bookmarked.contains(article);
  }
}
