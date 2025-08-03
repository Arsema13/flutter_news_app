import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static final String newsApiKey = dotenv.env['NEWS_API_KEY'] ?? '';

  static const String defaultCountry = 'us';

  static const List<String> categories = [
    'business',
    'entertainment',
    'general',
    'health',
    'science',
    'sports',
    'technology',
  ];
}
