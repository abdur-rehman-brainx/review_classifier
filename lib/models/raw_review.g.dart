// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'raw_review.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RawReviewImpl _$$RawReviewImplFromJson(Map<String, dynamic> json) =>
    _$RawReviewImpl(
      clientReviewId: json['clientReviewId'] as String,
      sessionId: json['sessionId'] as String,
      text: json['text'] as String,
      rating: (json['rating'] as num?)?.toInt(),
      date: json['date'] as String?,
      author: json['author'] as String?,
      platform: json['platform'] as String?,
      version: json['version'] as String?,
    );

Map<String, dynamic> _$$RawReviewImplToJson(_$RawReviewImpl instance) =>
    <String, dynamic>{
      'clientReviewId': instance.clientReviewId,
      'sessionId': instance.sessionId,
      'text': instance.text,
      'rating': instance.rating,
      'date': instance.date,
      'author': instance.author,
      'platform': instance.platform,
      'version': instance.version,
    };
