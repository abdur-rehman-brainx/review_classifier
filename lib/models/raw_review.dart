import 'package:freezed_annotation/freezed_annotation.dart';

part 'raw_review.freezed.dart';
part 'raw_review.g.dart';

@freezed
class RawReview with _$RawReview {
  const factory RawReview({
    required String clientReviewId,
    required String sessionId,
    required String text,
    int? rating,
    String? date,
    String? author,
    String? platform,
    String? version,
  }) = _RawReview;

  factory RawReview.fromJson(Map<String, dynamic> json) =>
      _$RawReviewFromJson(json);
}
