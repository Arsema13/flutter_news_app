import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/theme_provider.dart';
import '../providers/news_provider.dart';
import '../wide/setting_tile.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late String selectedCategory;
  bool notificationsEnabled = true;

  @override
  void initState() {
    super.initState();
    // Fetch current category from NewsProvider
    final newsProvider = Provider.of<NewsProvider>(context, listen: false);
    selectedCategory = newsProvider.category;
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final newsProvider = Provider.of<NewsProvider>(context);
    final isDarkMode = themeProvider.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Dark Mode Toggle
          SettingTile(
            icon: Icons.dark_mode,
            title: 'Dark Mode',
            trailing: Switch(
              value: isDarkMode,
              onChanged: (_) => themeProvider.toggleTheme(),
            ),
          ),
          const Divider(),

          // Notifications Toggle (UI Only)
          SettingTile(
            icon: Icons.notifications_active,
            title: 'Enable Notifications',
            trailing: Switch(
              value: notificationsEnabled,
              onChanged: (val) {
                setState(() {
                  notificationsEnabled = val;
                });
              },
            ),
          ),
          const Divider(),

          // Category Selector
          SettingTile(
            icon: Icons.category,
            title: 'Default Category',
            trailing: DropdownButton<String>(
              value: selectedCategory,
              items: const [
                DropdownMenuItem(value: 'general', child: Text('General')),
                DropdownMenuItem(value: 'business', child: Text('Business')),
                DropdownMenuItem(value: 'sports', child: Text('Sports')),
                DropdownMenuItem(value: 'technology', child: Text('Technology')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedCategory = value;
                  });
                  newsProvider.changeCategory(value);
                }
              },
            ),
          ),
          const Divider(),

          // App Version
          const SettingTile(
            icon: Icons.info_outline,
            title: 'App Version',
            subtitle: '1.0.0',
          ),
        ],
      ),
    );
  }
}
