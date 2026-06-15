import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:review_classifier/models/classified_review.dart';
import 'package:review_classifier/models/product_insights.dart';
import 'package:review_classifier/models/review_category.dart';

part 'analysis_session.freezed.dart';
part 'analysis_session.g.dart';

@freezed
class AnalysisSession with _$AnalysisSession {
  const factory AnalysisSession({
    required String id,
    required DateTime createdAt,
    required SessionStatus status,
    required int reviewCount,
    @Default([]) List<ClassifiedReview> reviews,
    ProductInsights? insights,
    String? appName,
  }) = _AnalysisSession;

  factory AnalysisSession.fromJson(Map<String, dynamic> json) =>
      _$AnalysisSessionFromJson(json);
}

extension AnalysisSessionX on AnalysisSession {
  int get totalReviews => reviews.length;

  int countByCategory(ReviewCategory category) =>
      reviews.where((r) => !r.failed && r.classification.category == category).length;

  Map<ReviewCategory, int> get categoryCounts => {
        for (final c in ReviewCategory.values) c: countByCategory(c),
      };

  List<ClassifiedReview> reviewsForCategory(ReviewCategory category) =>
      reviews
          .where((r) => !r.failed && r.classification.category == category)
          .toList()
        ..sort((a, b) =>
            b.classification.severity.compareTo(a.classification.severity));
}
