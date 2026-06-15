import 'package:json_annotation/json_annotation.dart';

enum ReviewCategory {
  @JsonValue('highPriorityIssue')
  highPriorityIssue,
  @JsonValue('regularPriorityIssue')
  regularPriorityIssue,
  @JsonValue('featureRequest')
  featureRequest,
  @JsonValue('positiveReview')
  positiveReview,
}

extension ReviewCategoryX on ReviewCategory {
  String get displayLabel => switch (this) {
        ReviewCategory.highPriorityIssue => 'High Priority Issue',
        ReviewCategory.regularPriorityIssue => 'Regular Priority Issue',
        ReviewCategory.featureRequest => 'Feature Request',
        ReviewCategory.positiveReview => 'Positive Review',
      };

  static ReviewCategory? fromDisplay(String value) {
    final normalized = value.trim().toLowerCase();
    for (final c in ReviewCategory.values) {
      if (c.displayLabel.toLowerCase() == normalized) return c;
    }
    if (normalized.contains('high') && normalized.contains('priority')) {
      return ReviewCategory.highPriorityIssue;
    }
    if (normalized.contains('regular')) {
      return ReviewCategory.regularPriorityIssue;
    }
    if (normalized.contains('feature')) {
      return ReviewCategory.featureRequest;
    }
    if (normalized.contains('positive')) {
      return ReviewCategory.positiveReview;
    }
    return null;
  }
}

enum ReviewSentiment {
  @JsonValue('negative')
  negative,
  @JsonValue('neutral')
  neutral,
  @JsonValue('positive')
  positive,
}

extension ReviewSentimentX on ReviewSentiment {
  String get displayLabel => switch (this) {
        ReviewSentiment.negative => 'Negative',
        ReviewSentiment.neutral => 'Neutral',
        ReviewSentiment.positive => 'Positive',
      };

  static ReviewSentiment? fromDisplay(String value) {
    final normalized = value.trim().toLowerCase();
    return switch (normalized) {
      'negative' => ReviewSentiment.negative,
      'neutral' => ReviewSentiment.neutral,
      'positive' => ReviewSentiment.positive,
      _ => null,
    };
  }
}

enum SessionStatus {
  @JsonValue('draft')
  draft,
  @JsonValue('processing')
  processing,
  @JsonValue('completed')
  completed,
  @JsonValue('partialFailure')
  partialFailure,
  @JsonValue('failed')
  failed,
}

enum SeverityBand {
  low,
  medium,
  high,
}

SeverityBand severityBand(int severity) {
  if (severity <= 3) return SeverityBand.low;
  if (severity <= 6) return SeverityBand.medium;
  return SeverityBand.high;
}

String severityBandLabel(int severity) => switch (severityBand(severity)) {
      SeverityBand.low => 'Low',
      SeverityBand.medium => 'Medium',
      SeverityBand.high => 'High',
    };
