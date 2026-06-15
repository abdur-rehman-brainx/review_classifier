// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'classification.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Classification _$ClassificationFromJson(Map<String, dynamic> json) {
  return _Classification.fromJson(json);
}

/// @nodoc
mixin _$Classification {
  ReviewCategory get category => throw _privateConstructorUsedError;
  ReviewSentiment get sentiment => throw _privateConstructorUsedError;
  int get severity => throw _privateConstructorUsedError;
  String get theme => throw _privateConstructorUsedError;
  String get summary => throw _privateConstructorUsedError;
  String get promptVersion => throw _privateConstructorUsedError;
  bool get needsReview => throw _privateConstructorUsedError;

  /// Serializes this Classification to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Classification
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClassificationCopyWith<Classification> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClassificationCopyWith<$Res> {
  factory $ClassificationCopyWith(
    Classification value,
    $Res Function(Classification) then,
  ) = _$ClassificationCopyWithImpl<$Res, Classification>;
  @useResult
  $Res call({
    ReviewCategory category,
    ReviewSentiment sentiment,
    int severity,
    String theme,
    String summary,
    String promptVersion,
    bool needsReview,
  });
}

/// @nodoc
class _$ClassificationCopyWithImpl<$Res, $Val extends Classification>
    implements $ClassificationCopyWith<$Res> {
  _$ClassificationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Classification
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = null,
    Object? sentiment = null,
    Object? severity = null,
    Object? theme = null,
    Object? summary = null,
    Object? promptVersion = null,
    Object? needsReview = null,
  }) {
    return _then(
      _value.copyWith(
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as ReviewCategory,
            sentiment: null == sentiment
                ? _value.sentiment
                : sentiment // ignore: cast_nullable_to_non_nullable
                      as ReviewSentiment,
            severity: null == severity
                ? _value.severity
                : severity // ignore: cast_nullable_to_non_nullable
                      as int,
            theme: null == theme
                ? _value.theme
                : theme // ignore: cast_nullable_to_non_nullable
                      as String,
            summary: null == summary
                ? _value.summary
                : summary // ignore: cast_nullable_to_non_nullable
                      as String,
            promptVersion: null == promptVersion
                ? _value.promptVersion
                : promptVersion // ignore: cast_nullable_to_non_nullable
                      as String,
            needsReview: null == needsReview
                ? _value.needsReview
                : needsReview // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ClassificationImplCopyWith<$Res>
    implements $ClassificationCopyWith<$Res> {
  factory _$$ClassificationImplCopyWith(
    _$ClassificationImpl value,
    $Res Function(_$ClassificationImpl) then,
  ) = __$$ClassificationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    ReviewCategory category,
    ReviewSentiment sentiment,
    int severity,
    String theme,
    String summary,
    String promptVersion,
    bool needsReview,
  });
}

/// @nodoc
class __$$ClassificationImplCopyWithImpl<$Res>
    extends _$ClassificationCopyWithImpl<$Res, _$ClassificationImpl>
    implements _$$ClassificationImplCopyWith<$Res> {
  __$$ClassificationImplCopyWithImpl(
    _$ClassificationImpl _value,
    $Res Function(_$ClassificationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Classification
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = null,
    Object? sentiment = null,
    Object? severity = null,
    Object? theme = null,
    Object? summary = null,
    Object? promptVersion = null,
    Object? needsReview = null,
  }) {
    return _then(
      _$ClassificationImpl(
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as ReviewCategory,
        sentiment: null == sentiment
            ? _value.sentiment
            : sentiment // ignore: cast_nullable_to_non_nullable
                  as ReviewSentiment,
        severity: null == severity
            ? _value.severity
            : severity // ignore: cast_nullable_to_non_nullable
                  as int,
        theme: null == theme
            ? _value.theme
            : theme // ignore: cast_nullable_to_non_nullable
                  as String,
        summary: null == summary
            ? _value.summary
            : summary // ignore: cast_nullable_to_non_nullable
                  as String,
        promptVersion: null == promptVersion
            ? _value.promptVersion
            : promptVersion // ignore: cast_nullable_to_non_nullable
                  as String,
        needsReview: null == needsReview
            ? _value.needsReview
            : needsReview // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ClassificationImpl implements _Classification {
  const _$ClassificationImpl({
    required this.category,
    required this.sentiment,
    required this.severity,
    required this.theme,
    required this.summary,
    this.promptVersion = 'v1',
    this.needsReview = false,
  });

  factory _$ClassificationImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClassificationImplFromJson(json);

  @override
  final ReviewCategory category;
  @override
  final ReviewSentiment sentiment;
  @override
  final int severity;
  @override
  final String theme;
  @override
  final String summary;
  @override
  @JsonKey()
  final String promptVersion;
  @override
  @JsonKey()
  final bool needsReview;

  @override
  String toString() {
    return 'Classification(category: $category, sentiment: $sentiment, severity: $severity, theme: $theme, summary: $summary, promptVersion: $promptVersion, needsReview: $needsReview)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClassificationImpl &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.sentiment, sentiment) ||
                other.sentiment == sentiment) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.theme, theme) || other.theme == theme) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.promptVersion, promptVersion) ||
                other.promptVersion == promptVersion) &&
            (identical(other.needsReview, needsReview) ||
                other.needsReview == needsReview));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    category,
    sentiment,
    severity,
    theme,
    summary,
    promptVersion,
    needsReview,
  );

  /// Create a copy of Classification
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClassificationImplCopyWith<_$ClassificationImpl> get copyWith =>
      __$$ClassificationImplCopyWithImpl<_$ClassificationImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ClassificationImplToJson(this);
  }
}

abstract class _Classification implements Classification {
  const factory _Classification({
    required final ReviewCategory category,
    required final ReviewSentiment sentiment,
    required final int severity,
    required final String theme,
    required final String summary,
    final String promptVersion,
    final bool needsReview,
  }) = _$ClassificationImpl;

  factory _Classification.fromJson(Map<String, dynamic> json) =
      _$ClassificationImpl.fromJson;

  @override
  ReviewCategory get category;
  @override
  ReviewSentiment get sentiment;
  @override
  int get severity;
  @override
  String get theme;
  @override
  String get summary;
  @override
  String get promptVersion;
  @override
  bool get needsReview;

  /// Create a copy of Classification
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClassificationImplCopyWith<_$ClassificationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
