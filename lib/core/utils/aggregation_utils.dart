import 'package:review_classifier/models/classified_review.dart';
import 'package:review_classifier/models/review_category.dart';
import 'package:review_classifier/models/theme_group.dart';

class AggregationUtils {
  static String normalizeTheme(String theme) => theme.trim().toLowerCase();

  static List<ThemeGroup> buildThemeGroups(
    List<ClassifiedReview> reviews,
    ReviewCategory category, {
    bool sortBySeverity = true,
  }) {
    final filtered =
        reviews.where((r) => !r.failed && r.classification.category == category);
    final map = <String, List<ClassifiedReview>>{};

    for (final r in filtered) {
      final key = normalizeTheme(r.classification.theme);
      map.putIfAbsent(key, () => []).add(r);
    }

    final groups = map.entries.map((e) {
      final list = e.value;
      final displayTheme = list.first.classification.theme;
      final severities = list.map((r) => r.classification.severity).toList();
      final maxSev = severities.reduce((a, b) => a > b ? a : b);
      final avgSev = severities.reduce((a, b) => a + b) / severities.length;
      return ThemeGroup(
        theme: displayTheme,
        category: category,
        count: list.length,
        maxSeverity: maxSev,
        avgSeverity: avgSev,
        reviewIds: list.map((r) => r.clientReviewId).toList(),
      );
    }).toList();

    if (sortBySeverity) {
      groups.sort((a, b) {
        final sev = b.maxSeverity.compareTo(a.maxSeverity);
        if (sev != 0) return sev;
        final count = b.count.compareTo(a.count);
        if (count != 0) return count;
        return a.theme.compareTo(b.theme);
      });
    } else {
      groups.sort((a, b) {
        final count = b.count.compareTo(a.count);
        if (count != 0) return count;
        return a.theme.compareTo(b.theme);
      });
    }
    return groups;
  }

  static List<ThemeGroup> topIssues(List<ClassifiedReview> reviews, {int limit = 5}) {
    final high = buildThemeGroups(reviews, ReviewCategory.highPriorityIssue);
    final regular =
        buildThemeGroups(reviews, ReviewCategory.regularPriorityIssue);
    final combined = [...high, ...regular];
    combined.sort((a, b) {
      final sev = b.maxSeverity.compareTo(a.maxSeverity);
      if (sev != 0) return sev;
      return b.count.compareTo(a.count);
    });
    return combined.take(limit).toList();
  }

  static List<ThemeGroup> topFeatures(List<ClassifiedReview> reviews, {int limit = 5}) {
    return buildThemeGroups(
      reviews,
      ReviewCategory.featureRequest,
      sortBySeverity: false,
    ).take(limit).toList();
  }

  static Map<ReviewSentiment, int> sentimentCounts(List<ClassifiedReview> reviews) {
    final counts = {
      ReviewSentiment.negative: 0,
      ReviewSentiment.neutral: 0,
      ReviewSentiment.positive: 0,
    };
    for (final r in reviews.where((r) => !r.failed)) {
      counts[r.classification.sentiment] =
          (counts[r.classification.sentiment] ?? 0) + 1;
    }
    return counts;
  }
}
