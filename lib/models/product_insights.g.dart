// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_insights.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InsightRecommendationImpl _$$InsightRecommendationImplFromJson(
  Map<String, dynamic> json,
) => _$InsightRecommendationImpl(
  title: json['title'] as String,
  description: json['description'] as String,
  priority: json['priority'] as String,
);

Map<String, dynamic> _$$InsightRecommendationImplToJson(
  _$InsightRecommendationImpl instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'priority': instance.priority,
};

_$SentimentPercentagesImpl _$$SentimentPercentagesImplFromJson(
  Map<String, dynamic> json,
) => _$SentimentPercentagesImpl(
  negative: (json['negative'] as num).toDouble(),
  neutral: (json['neutral'] as num).toDouble(),
  positive: (json['positive'] as num).toDouble(),
);

Map<String, dynamic> _$$SentimentPercentagesImplToJson(
  _$SentimentPercentagesImpl instance,
) => <String, dynamic>{
  'negative': instance.negative,
  'neutral': instance.neutral,
  'positive': instance.positive,
};

_$ProductInsightsImpl _$$ProductInsightsImplFromJson(
  Map<String, dynamic> json,
) => _$ProductInsightsImpl(
  sessionId: json['sessionId'] as String,
  executiveSummary: json['executiveSummary'] as String,
  recommendations: (json['recommendations'] as List<dynamic>)
      .map((e) => InsightRecommendation.fromJson(e as Map<String, dynamic>))
      .toList(),
  sentimentPercentages: SentimentPercentages.fromJson(
    json['sentimentPercentages'] as Map<String, dynamic>,
  ),
  topCriticalIssue: json['topCriticalIssue'] as String?,
  topFeatureRequest: json['topFeatureRequest'] as String?,
  promptVersion: json['promptVersion'] as String? ?? 'v1',
);

Map<String, dynamic> _$$ProductInsightsImplToJson(
  _$ProductInsightsImpl instance,
) => <String, dynamic>{
  'sessionId': instance.sessionId,
  'executiveSummary': instance.executiveSummary,
  'recommendations': instance.recommendations,
  'sentimentPercentages': instance.sentimentPercentages,
  'topCriticalIssue': instance.topCriticalIssue,
  'topFeatureRequest': instance.topFeatureRequest,
  'promptVersion': instance.promptVersion,
};
