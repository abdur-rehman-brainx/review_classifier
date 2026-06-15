// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analysis_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnalysisSessionImpl _$$AnalysisSessionImplFromJson(
  Map<String, dynamic> json,
) => _$AnalysisSessionImpl(
  id: json['id'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  status: $enumDecode(_$SessionStatusEnumMap, json['status']),
  reviewCount: (json['reviewCount'] as num).toInt(),
  reviews:
      (json['reviews'] as List<dynamic>?)
          ?.map((e) => ClassifiedReview.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  insights: json['insights'] == null
      ? null
      : ProductInsights.fromJson(json['insights'] as Map<String, dynamic>),
  appName: json['appName'] as String?,
);

Map<String, dynamic> _$$AnalysisSessionImplToJson(
  _$AnalysisSessionImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'createdAt': instance.createdAt.toIso8601String(),
  'status': _$SessionStatusEnumMap[instance.status]!,
  'reviewCount': instance.reviewCount,
  'reviews': instance.reviews,
  'insights': instance.insights,
  'appName': instance.appName,
};

const _$SessionStatusEnumMap = {
  SessionStatus.draft: 'draft',
  SessionStatus.processing: 'processing',
  SessionStatus.completed: 'completed',
  SessionStatus.partialFailure: 'partialFailure',
  SessionStatus.failed: 'failed',
};
