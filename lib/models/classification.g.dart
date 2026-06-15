// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'classification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ClassificationImpl _$$ClassificationImplFromJson(Map<String, dynamic> json) =>
    _$ClassificationImpl(
      category: $enumDecode(_$ReviewCategoryEnumMap, json['category']),
      sentiment: $enumDecode(_$ReviewSentimentEnumMap, json['sentiment']),
      severity: (json['severity'] as num).toInt(),
      theme: json['theme'] as String,
      summary: json['summary'] as String,
      promptVersion: json['promptVersion'] as String? ?? 'v1',
      needsReview: json['needsReview'] as bool? ?? false,
    );

Map<String, dynamic> _$$ClassificationImplToJson(
  _$ClassificationImpl instance,
) => <String, dynamic>{
  'category': _$ReviewCategoryEnumMap[instance.category]!,
  'sentiment': _$ReviewSentimentEnumMap[instance.sentiment]!,
  'severity': instance.severity,
  'theme': instance.theme,
  'summary': instance.summary,
  'promptVersion': instance.promptVersion,
  'needsReview': instance.needsReview,
};

const _$ReviewCategoryEnumMap = {
  ReviewCategory.highPriorityIssue: 'highPriorityIssue',
  ReviewCategory.regularPriorityIssue: 'regularPriorityIssue',
  ReviewCategory.featureRequest: 'featureRequest',
  ReviewCategory.positiveReview: 'positiveReview',
};

const _$ReviewSentimentEnumMap = {
  ReviewSentiment.negative: 'negative',
  ReviewSentiment.neutral: 'neutral',
  ReviewSentiment.positive: 'positive',
};
