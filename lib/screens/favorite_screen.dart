import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';  // Use NewsProvider, NOT FavoritesProvider
import '../wide/article_card.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookmarks = context.watch<NewsProvider>().bookmarkedArticles;

    return Scaffold(
      appBar: AppBar(title: const Text('🔖 Bookmarked Articles')),
      body: bookmarks.isEmpty
          ? const Center(child: Text("No bookmarks yet."))
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemCount: bookmarks.length,
              itemBuilder: (_, i) => ArticleCard(article: bookmarks[i]),
            ),
    );
  }
}
