import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:review_classifier/models/review_category.dart';

part 'theme_group.freezed.dart';
part 'theme_group.g.dart';

@freezed
class ThemeGroup with _$ThemeGroup {
  const factory ThemeGroup({
    required String theme,
    required ReviewCategory category,
    required int count,
    required int maxSeverity,
    required double avgSeverity,
    required List<String> reviewIds,
  }) = _ThemeGroup;

  factory ThemeGroup.fromJson(Map<String, dynamic> json) =>
      _$ThemeGroupFromJson(json);
}
