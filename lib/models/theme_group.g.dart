// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'theme_group.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ThemeGroupImpl _$$ThemeGroupImplFromJson(Map<String, dynamic> json) =>
    _$ThemeGroupImpl(
      theme: json['theme'] as String,
      category: $enumDecode(_$ReviewCategoryEnumMap, json['category']),
      count: (json['count'] as num).toInt(),
      maxSeverity: (json['maxSeverity'] as num).toInt(),
      avgSeverity: (json['avgSeverity'] as num).toDouble(),
      reviewIds: (json['reviewIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$ThemeGroupImplToJson(_$ThemeGroupImpl instance) =>
    <String, dynamic>{
      'theme': instance.theme,
      'category': _$ReviewCategoryEnumMap[instance.category]!,
      'count': instance.count,
      'maxSeverity': instance.maxSeverity,
      'avgSeverity': instance.avgSeverity,
      'reviewIds': instance.reviewIds,
    };

const _$ReviewCategoryEnumMap = {
  ReviewCategory.highPriorityIssue: 'highPriorityIssue',
  ReviewCategory.regularPriorityIssue: 'regularPriorityIssue',
  ReviewCategory.featureRequest: 'featureRequest',
  ReviewCategory.positiveReview: 'positiveReview',
};
