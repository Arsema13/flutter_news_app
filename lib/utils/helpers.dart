import 'package:intl/intl.dart';

class Helpers {
  /// Formats a DateTime or date string into readable format.
  static String formatDate(String? dateStr) {
    try {
      final date = DateTime.parse(dateStr ?? '');
      return DateFormat('yMMMd').format(date);
    } catch (_) {
      return '';
    }
  }

  /// Validates a URL string.
  static bool isValidUrl(String? url) {
    if (url == null || url.isEmpty) return false;
    final uri = Uri.tryParse(url);
    return uri != null && uri.hasAbsolutePath;
  }

  /// Truncates long text with ellipsis
  static String truncate(String text, {int maxLength = 100}) {
    return text.length <= maxLength ? text : '${text.substring(0, maxLength)}...';
  }
}
