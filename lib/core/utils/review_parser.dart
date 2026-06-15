import 'dart:convert';

import 'package:review_classifier/core/constants/app_constants.dart';

class ReviewParser {
  static List<String> parsePaste(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return [];

    if (trimmed.contains('---') || trimmed.contains('|||')) {
      final delimiter = trimmed.contains('---') ? '---' : '|||';
      return trimmed
          .split(delimiter)
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();
    }

    return trimmed
        .split(RegExp(r'\n+'))
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
  }

  static List<String> parseCsv(String content) {
    final lines = content.split(RegExp(r'\r?\n'));
    if (lines.isEmpty) return [];

    final header = _parseCsvLine(lines.first).map((h) => h.toLowerCase()).toList();
    var textIndex = header.indexOf('review_text');
    if (textIndex < 0) textIndex = header.indexOf('text');
    if (textIndex < 0) textIndex = header.length > 1 ? 0 : -1;

    if (textIndex < 0) {
      return lines.skip(1).map((l) => l.trim()).where((l) => l.isNotEmpty).toList();
    }

    final reviews = <String>[];
    for (var i = 1; i < lines.length; i++) {
      final line = lines[i].trim();
      if (line.isEmpty) continue;
      final cols = _parseCsvLine(line);
      if (textIndex < cols.length) {
        final text = cols[textIndex].trim();
        if (text.isNotEmpty) reviews.add(text);
      }
    }
    return reviews;
  }

  static List<String> parseJson(String content) {
    final decoded = jsonDecode(content);
    if (decoded is List) {
      return decoded
          .map((e) => _textFromItem(e))
          .whereType<String>()
          .toList();
    }
    if (decoded is Map<String, dynamic>) {
      if (decoded['reviews'] is List) {
        return (decoded['reviews'] as List)
            .map((e) => _textFromItem(e))
            .whereType<String>()
            .toList();
      }
    }
    throw const FormatException('JSON must be an array or { "reviews": [...] }');
  }

  static String? _textFromItem(dynamic item) {
    if (item is String) return item.trim().isEmpty ? null : item.trim();
    if (item is Map) {
      final text = item['text'] ?? item['review_text'] ?? item['body'];
      if (text is String && text.trim().isNotEmpty) return text.trim();
    }
    return null;
  }

  static List<String> _parseCsvLine(String line) {
    final result = <String>[];
    final buffer = StringBuffer();
    var inQuotes = false;
    for (var i = 0; i < line.length; i++) {
      final c = line[i];
      if (c == '"') {
        inQuotes = !inQuotes;
      } else if (c == ',' && !inQuotes) {
        result.add(buffer.toString());
        buffer.clear();
      } else {
        buffer.write(c);
      }
    }
    result.add(buffer.toString());
    return result;
  }

  static void validateCount(List<String> reviews) {
    if (reviews.isEmpty) {
      throw const FormatException('No reviews found in import.');
    }
    if (reviews.length > AppConstants.maxReviewsPerSession) {
      throw FormatException(
        'Maximum ${AppConstants.maxReviewsPerSession} reviews per session.',
      );
    }
  }
}
