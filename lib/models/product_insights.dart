import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_insights.freezed.dart';
part 'product_insights.g.dart';

@freezed
class InsightRecommendation with _$InsightRecommendation {
  const factory InsightRecommendation({
    required String title,
    required String description,
    required String priority,
  }) = _InsightRecommendation;

  factory InsightRecommendation.fromJson(Map<String, dynamic> json) =>
      _$InsightRecommendationFromJson(json);
}

@freezed
class SentimentPercentages with _$SentimentPercentages {
  const factory SentimentPercentages({
    required double negative,
    required double neutral,
    required double positive,
  }) = _SentimentPercentages;

  factory SentimentPercentages.fromJson(Map<String, dynamic> json) =>
      _$SentimentPercentagesFromJson(json);
}

@freezed
class ProductInsights with _$ProductInsights {
  const factory ProductInsights({
    required String sessionId,
    required String executiveSummary,
    required List<InsightRecommendation> recommendations,
    required SentimentPercentages sentimentPercentages,
    String? topCriticalIssue,
    String? topFeatureRequest,
    @Default('v1') String promptVersion,
  }) = _ProductInsights;

  factory ProductInsights.fromJson(Map<String, dynamic> json) =>
      _$ProductInsightsFromJson(json);
}
