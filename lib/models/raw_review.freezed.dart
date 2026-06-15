// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'raw_review.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RawReview _$RawReviewFromJson(Map<String, dynamic> json) {
  return _RawReview.fromJson(json);
}

/// @nodoc
mixin _$RawReview {
  String get clientReviewId => throw _privateConstructorUsedError;
  String get sessionId => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;
  int? get rating => throw _privateConstructorUsedError;
  String? get date => throw _privateConstructorUsedError;
  String? get author => throw _privateConstructorUsedError;
  String? get platform => throw _privateConstructorUsedError;
  String? get version => throw _privateConstructorUsedError;

  /// Serializes this RawReview to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RawReview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RawReviewCopyWith<RawReview> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RawReviewCopyWith<$Res> {
  factory $RawReviewCopyWith(RawReview value, $Res Function(RawReview) then) =
      _$RawReviewCopyWithImpl<$Res, RawReview>;
  @useResult
  $Res call({
    String clientReviewId,
    String sessionId,
    String text,
    int? rating,
    String? date,
    String? author,
    String? platform,
    String? version,
  });
}

/// @nodoc
class _$RawReviewCopyWithImpl<$Res, $Val extends RawReview>
    implements $RawReviewCopyWith<$Res> {
  _$RawReviewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RawReview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? clientReviewId = null,
    Object? sessionId = null,
    Object? text = null,
    Object? rating = freezed,
    Object? date = freezed,
    Object? author = freezed,
    Object? platform = freezed,
    Object? version = freezed,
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RawReviewImplCopyWith<$Res>
    implements $RawReviewCopyWith<$Res> {
  factory _$$RawReviewImplCopyWith(
    _$RawReviewImpl value,
    $Res Function(_$RawReviewImpl) then,
  ) = __$$RawReviewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String clientReviewId,
    String sessionId,
    String text,
    int? rating,
    String? date,
    String? author,
    String? platform,
    String? version,
  });
}

/// @nodoc
class __$$RawReviewImplCopyWithImpl<$Res>
    extends _$RawReviewCopyWithImpl<$Res, _$RawReviewImpl>
    implements _$$RawReviewImplCopyWith<$Res> {
  __$$RawReviewImplCopyWithImpl(
    _$RawReviewImpl _value,
    $Res Function(_$RawReviewImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RawReview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? clientReviewId = null,
    Object? sessionId = null,
    Object? text = null,
    Object? rating = freezed,
    Object? date = freezed,
    Object? author = freezed,
    Object? platform = freezed,
    Object? version = freezed,
  }) {
    return _then(
      _$RawReviewImpl(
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RawReviewImpl implements _RawReview {
  const _$RawReviewImpl({
    required this.clientReviewId,
    required this.sessionId,
    required this.text,
    this.rating,
    this.date,
    this.author,
    this.platform,
    this.version,
  });

  factory _$RawReviewImpl.fromJson(Map<String, dynamic> json) =>
      _$$RawReviewImplFromJson(json);

  @override
  final String clientReviewId;
  @override
  final String sessionId;
  @override
  final String text;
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
  String toString() {
    return 'RawReview(clientReviewId: $clientReviewId, sessionId: $sessionId, text: $text, rating: $rating, date: $date, author: $author, platform: $platform, version: $version)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RawReviewImpl &&
            (identical(other.clientReviewId, clientReviewId) ||
                other.clientReviewId == clientReviewId) &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.author, author) || other.author == author) &&
            (identical(other.platform, platform) ||
                other.platform == platform) &&
            (identical(other.version, version) || other.version == version));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    clientReviewId,
    sessionId,
    text,
    rating,
    date,
    author,
    platform,
    version,
  );

  /// Create a copy of RawReview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RawReviewImplCopyWith<_$RawReviewImpl> get copyWith =>
      __$$RawReviewImplCopyWithImpl<_$RawReviewImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RawReviewImplToJson(this);
  }
}

abstract class _RawReview implements RawReview {
  const factory _RawReview({
    required final String clientReviewId,
    required final String sessionId,
    required final String text,
    final int? rating,
    final String? date,
    final String? author,
    final String? platform,
    final String? version,
  }) = _$RawReviewImpl;

  factory _RawReview.fromJson(Map<String, dynamic> json) =
      _$RawReviewImpl.fromJson;

  @override
  String get clientReviewId;
  @override
  String get sessionId;
  @override
  String get text;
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

  /// Create a copy of RawReview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RawReviewImplCopyWith<_$RawReviewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
