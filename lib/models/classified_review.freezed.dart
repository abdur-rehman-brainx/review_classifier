// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'classified_review.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ClassifiedReview _$ClassifiedReviewFromJson(Map<String, dynamic> json) {
  return _ClassifiedReview.fromJson(json);
}

/// @nodoc
mixin _$ClassifiedReview {
  String get clientReviewId => throw _privateConstructorUsedError;
  String get sessionId => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;
  Classification get classification => throw _privateConstructorUsedError;
  int? get rating => throw _privateConstructorUsedError;
  String? get date => throw _privateConstructorUsedError;
  String? get author => throw _privateConstructorUsedError;
  String? get platform => throw _privateConstructorUsedError;
  String? get version => throw _privateConstructorUsedError;
  bool get failed => throw _privateConstructorUsedError;
  String? get failureReason => throw _privateConstructorUsedError;

  /// Serializes this ClassifiedReview to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ClassifiedReview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClassifiedReviewCopyWith<ClassifiedReview> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClassifiedReviewCopyWith<$Res> {
  factory $ClassifiedReviewCopyWith(
    ClassifiedReview value,
    $Res Function(ClassifiedReview) then,
  ) = _$ClassifiedReviewCopyWithImpl<$Res, ClassifiedReview>;
  @useResult
  $Res call({
    String clientReviewId,
    String sessionId,
    String text,
    Classification classification,
    int? rating,
    String? date,
    String? author,
    String? platform,
    String? version,
    bool failed,
    String? failureReason,
  });

  $ClassificationCopyWith<$Res> get classification;
}

/// @nodoc
class _$ClassifiedReviewCopyWithImpl<$Res, $Val extends ClassifiedReview>
    implements $ClassifiedReviewCopyWith<$Res> {
  _$ClassifiedReviewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ClassifiedReview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? clientReviewId = null,
    Object? sessionId = null,
    Object? text = null,
    Object? classification = null,
    Object? rating = freezed,
    Object? date = freezed,
    Object? author = freezed,
    Object? platform = freezed,
    Object? version = freezed,
    Object? failed = null,
    Object? failureReason = freezed,
  }) {
    return _then(
      _value.copyWith(
            clientReviewId: null == clientReviewId
                ? _value.clientReviewId
                : clientReviewId // ignore: cast_nullable_to_non_nullable
                      as String,
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as String,
            text: null == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String,
            classification: null == classification
                ? _value.classification
                : classification // ignore: cast_nullable_to_non_nullable
                      as Classification,
            rating: freezed == rating
                ? _value.rating
                : rating // ignore: cast_nullable_to_non_nullable
                      as int?,
            date: freezed == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String?,
            author: freezed == author
                ? _value.author
                : author // ignore: cast_nullable_to_non_nullable
                      as String?,
            platform: freezed == platform
                ? _value.platform
                : platform // ignore: cast_nullable_to_non_nullable
                      as String?,
            version: freezed == version
                ? _value.version
                : version // ignore: cast_nullable_to_non_nullable
                      as String?,
            failed: null == failed
                ? _value.failed
                : failed // ignore: cast_nullable_to_non_nullable
                      as bool,
            failureReason: freezed == failureReason
                ? _value.failureReason
                : failureReason // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of ClassifiedReview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ClassificationCopyWith<$Res> get classification {
    return $ClassificationCopyWith<$Res>(_value.classification, (value) {
      return _then(_value.copyWith(classification: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ClassifiedReviewImplCopyWith<$Res>
    implements $ClassifiedReviewCopyWith<$Res> {
  factory _$$ClassifiedReviewImplCopyWith(
    _$ClassifiedReviewImpl value,
    $Res Function(_$ClassifiedReviewImpl) then,
  ) = __$$ClassifiedReviewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String clientReviewId,
    String sessionId,
    String text,
    Classification classification,
    int? rating,
    String? date,
    String? author,
    String? platform,
    String? version,
    bool failed,
    String? failureReason,
  });

  @override
  $ClassificationCopyWith<$Res> get classification;
}

/// @nodoc
class __$$ClassifiedReviewImplCopyWithImpl<$Res>
    extends _$ClassifiedReviewCopyWithImpl<$Res, _$ClassifiedReviewImpl>
    implements _$$ClassifiedReviewImplCopyWith<$Res> {
  __$$ClassifiedReviewImplCopyWithImpl(
    _$ClassifiedReviewImpl _value,
    $Res Function(_$ClassifiedReviewImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ClassifiedReview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? clientReviewId = null,
    Object? sessionId = null,
    Object? text = null,
    Object? classification = null,
    Object? rating = freezed,
    Object? date = freezed,
    Object? author = freezed,
    Object? platform = freezed,
    Object? version = freezed,
    Object? failed = null,
    Object? failureReason = freezed,
  }) {
    return _then(
      _$ClassifiedReviewImpl(
        clientReviewId: null == clientReviewId
            ? _value.clientReviewId
            : clientReviewId // ignore: cast_nullable_to_non_nullable
                  as String,
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as String,
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        classification: null == classification
            ? _value.classification
            : classification // ignore: cast_nullable_to_non_nullable
                  as Classification,
        rating: freezed == rating
            ? _value.rating
            : rating // ignore: cast_nullable_to_non_nullable
                  as int?,
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String?,
        author: freezed == author
            ? _value.author
            : author // ignore: cast_nullable_to_non_nullable
                  as String?,
        platform: freezed == platform
            ? _value.platform
            : platform // ignore: cast_nullable_to_non_nullable
                  as String?,
        version: freezed == version
            ? _value.version
            : version // ignore: cast_nullable_to_non_nullable
                  as String?,
        failed: null == failed
            ? _value.failed
            : failed // ignore: cast_nullable_to_non_nullable
                  as bool,
        failureReason: freezed == failureReason
            ? _value.failureReason
            : failureReason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ClassifiedReviewImpl implements _ClassifiedReview {
  const _$ClassifiedReviewImpl({
    required this.clientReviewId,
    required this.sessionId,
    required this.text,
    required this.classification,
    this.rating,
    this.date,
    this.author,
    this.platform,
    this.version,
    this.failed = false,
    this.failureReason,
  });

  factory _$ClassifiedReviewImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClassifiedReviewImplFromJson(json);

  @override
  final String clientReviewId;
  @override
  final String sessionId;
  @override
  final String text;
  @override
  final Classification classification;
  @override
  final int? rating;
  @override
  final String? date;
  @override
  final String? author;
  @override
  final String? platform;
  @override
  final String? version;
  @override
  @JsonKey()
  final bool failed;
  @override
  final String? failureReason;

  @override
  String toString() {
    return 'ClassifiedReview(clientReviewId: $clientReviewId, sessionId: $sessionId, text: $text, classification: $classification, rating: $rating, date: $date, author: $author, platform: $platform, version: $version, failed: $failed, failureReason: $failureReason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClassifiedReviewImpl &&
            (identical(other.clientReviewId, clientReviewId) ||
                other.clientReviewId == clientReviewId) &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.classification, classification) ||
                other.classification == classification) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.author, author) || other.author == author) &&
            (identical(other.platform, platform) ||
                other.platform == platform) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.failed, failed) || other.failed == failed) &&
            (identical(other.failureReason, failureReason) ||
                other.failureReason == failureReason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    clientReviewId,
    sessionId,
    text,
    classification,
    rating,
    date,
    author,
    platform,
    version,
    failed,
    failureReason,
  );

  /// Create a copy of ClassifiedReview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClassifiedReviewImplCopyWith<_$ClassifiedReviewImpl> get copyWith =>
      __$$ClassifiedReviewImplCopyWithImpl<_$ClassifiedReviewImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ClassifiedReviewImplToJson(this);
  }
}

abstract class _ClassifiedReview implements ClassifiedReview {
  const factory _ClassifiedReview({
    required final String clientReviewId,
    required final String sessionId,
    required final String text,
    required final Classification classification,
    final int? rating,
    final String? date,
    final String? author,
    final String? platform,
    final String? version,
    final bool failed,
    final String? failureReason,
  }) = _$ClassifiedReviewImpl;

  factory _ClassifiedReview.fromJson(Map<String, dynamic> json) =
      _$ClassifiedReviewImpl.fromJson;

  @override
  String get clientReviewId;
  @override
  String get sessionId;
  @override
  String get text;
  @override
  Classification get classification;
  @override
  int? get rating;
  @override
  String? get date;
  @override
  String? get author;
  @override
  String? get platform;
  @override
  String? get version;
  @override
  bool get failed;
  @override
  String? get failureReason;

  /// Create a copy of ClassifiedReview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClassifiedReviewImplCopyWith<_$ClassifiedReviewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
