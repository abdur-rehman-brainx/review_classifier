import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:review_classifier/models/classification.dart';
import 'package:review_classifier/models/raw_review.dart';

part 'classified_review.freezed.dart';
part 'classified_review.g.dart';

@freezed
class ClassifiedReview with _$ClassifiedReview {
  const factory ClassifiedReview({
    required String clientReviewId,
    required String sessionId,
    required String text,
    required Classification classification,
    int? rating,
    String? date,
    String? author,
    String? platform,
    String? version,
    @Default(false) bool failed,
    String? failureReason,
  }) = _ClassifiedReview;

  factory ClassifiedReview.fromJson(Map<String, dynamic> json) =>
      _$ClassifiedReviewFromJson(json);

  factory ClassifiedReview.fromRaw(RawReview raw, Classification c) =>
      ClassifiedReview(
        clientReviewId: raw.clientReviewId,
        sessionId: raw.sessionId,
        text: raw.text,
        classification: c,
        rating: raw.rating,
        date: raw.date,
        author: raw.author,
        platform: raw.platform,
        version: raw.version,
      );
}
