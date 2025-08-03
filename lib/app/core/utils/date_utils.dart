import 'package:intl/intl.dart';

/// Utility class for date and time operations
class DateUtils {
  static final DateFormat _defaultDateFormat = DateFormat('yyyy-MM-dd');
  static final DateFormat _defaultDateTimeFormat =
      DateFormat('yyyy-MM-dd HH:mm:ss');
  static final DateFormat _displayDateFormat = DateFormat('MMM dd, yyyy');
  static final DateFormat _displayDateTimeFormat =
      DateFormat('MMM dd, yyyy HH:mm');

  /// Format DateTime to string using default format
  static String formatDate(DateTime dateTime) {
    return _defaultDateFormat.format(dateTime);
  }

  /// Format DateTime to string using default datetime format
  static String formatDateTime(DateTime dateTime) {
    return _defaultDateTimeFormat.format(dateTime);
  }

  /// Format DateTime for display purposes
  static String formatDisplayDate(DateTime dateTime) {
    return _displayDateFormat.format(dateTime);
  }

  /// Format DateTime for display purposes with time
  static String formatDisplayDateTime(DateTime dateTime) {
    return _displayDateTimeFormat.format(dateTime);
  }

  /// Parse date string to DateTime
  static DateTime? parseDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;

    try {
      return DateTime.parse(dateString);
    } catch (e) {
      return null;
    }
  }

  /// Get relative time string (e.g., "2 hours ago")
  static String getRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 7) {
      return formatDisplayDate(dateTime);
    } else if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
    } else {
      return 'Just now';
    }
  }

  /// Check if date is today
  static bool isToday(DateTime dateTime) {
    final now = DateTime.now();
    return dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day;
  }

  /// Check if date is yesterday
  static bool isYesterday(DateTime dateTime) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return dateTime.year == yesterday.year &&
        dateTime.month == yesterday.month &&
        dateTime.day == yesterday.day;
  }
}
