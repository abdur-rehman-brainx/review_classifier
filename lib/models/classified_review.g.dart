// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'classified_review.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ClassifiedReviewImpl _$$ClassifiedReviewImplFromJson(
  Map<String, dynamic> json,
) => _$ClassifiedReviewImpl(
  clientReviewId: json['clientReviewId'] as String,
  sessionId: json['sessionId'] as String,
  text: json['text'] as String,
  classification: Classification.fromJson(
    json['classification'] as Map<String, dynamic>,
  ),
  rating: (json['rating'] as num?)?.toInt(),
  date: json['date'] as String?,
  author: json['author'] as String?,
  platform: json['platform'] as String?,
  version: json['version'] as String?,
  failed: json['failed'] as bool? ?? false,
  failureReason: json['failureReason'] as String?,
);

Map<String, dynamic> _$$ClassifiedReviewImplToJson(
  _$ClassifiedReviewImpl instance,
) => <String, dynamic>{
  'clientReviewId': instance.clientReviewId,
  'sessionId': instance.sessionId,
  'text': instance.text,
  'classification': instance.classification,
  'rating': instance.rating,
  'date': instance.date,
  'author': instance.author,
  'platform': instance.platform,
  'version': instance.version,
  'failed': instance.failed,
  'failureReason': instance.failureReason,
};
