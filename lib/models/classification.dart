import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:review_classifier/models/review_category.dart';

part 'classification.freezed.dart';
part 'classification.g.dart';

@freezed
class Classification with _$Classification {
  const factory Classification({
    required ReviewCategory category,
    required ReviewSentiment sentiment,
    required int severity,
    required String theme,
    required String summary,
    @Default('v1') String promptVersion,
    @Default(false) bool needsReview,
  }) = _Classification;

  factory Classification.fromJson(Map<String, dynamic> json) =>
      _$ClassificationFromJson(json);
}
