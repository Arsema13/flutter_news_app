import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/news_provider.dart';
import '../wide/article_card.dart';
import '../wide/loading_widget.dart';
import '../app/config.dart';
import '../screens/setting_screen.dart';
import '../screens/favorite_screen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        title: const Text(
          '📰 Top Headlines',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
        elevation: 3,
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark),
            tooltip: 'Bookmarks',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoriteScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Settings',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.category),
            tooltip: 'Select Category',
            onSelected: (category) {
              provider.changeCategory(category);
            },
            itemBuilder: (context) => AppConfig.categories
                .map(
                  (c) => PopupMenuItem(
                    value: c,
                    child: Text(
                      c[0].toUpperCase() + c.substring(1),
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: provider.isLoading
              ? const LoadingWidget()
              : provider.error.isNotEmpty
                  ? Center(
                      child: Text(
                        provider.error,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: theme.colorScheme.error,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: () async {
                        await provider.refreshNews();
                      },
                      child: ListView.separated(
                        padding: const EdgeInsets.only(top: 8),
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 14),
                        itemCount: provider.articles.length,
                        itemBuilder: (context, index) {
                          return ArticleCard(article: provider.articles[index]);
                        },
                      ),
                    ),
        ),
      ),
    );
  }
}
