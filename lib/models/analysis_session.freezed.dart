// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analysis_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AnalysisSession _$AnalysisSessionFromJson(Map<String, dynamic> json) {
  return _AnalysisSession.fromJson(json);
}

/// @nodoc
mixin _$AnalysisSession {
  String get id => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  SessionStatus get status => throw _privateConstructorUsedError;
  int get reviewCount => throw _privateConstructorUsedError;
  List<ClassifiedReview> get reviews => throw _privateConstructorUsedError;
  ProductInsights? get insights => throw _privateConstructorUsedError;
  String? get appName => throw _privateConstructorUsedError;

  /// Serializes this AnalysisSession to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalysisSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalysisSessionCopyWith<AnalysisSession> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalysisSessionCopyWith<$Res> {
  factory $AnalysisSessionCopyWith(
    AnalysisSession value,
    $Res Function(AnalysisSession) then,
  ) = _$AnalysisSessionCopyWithImpl<$Res, AnalysisSession>;
  @useResult
  $Res call({
    String id,
    DateTime createdAt,
    SessionStatus status,
    int reviewCount,
    List<ClassifiedReview> reviews,
    ProductInsights? insights,
    String? appName,
  });

  $ProductInsightsCopyWith<$Res>? get insights;
}

/// @nodoc
class _$AnalysisSessionCopyWithImpl<$Res, $Val extends AnalysisSession>
    implements $AnalysisSessionCopyWith<$Res> {
  _$AnalysisSessionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalysisSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? status = null,
    Object? reviewCount = null,
    Object? reviews = null,
    Object? insights = freezed,
    Object? appName = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as SessionStatus,
            reviewCount: null == reviewCount
                ? _value.reviewCount
                : reviewCount // ignore: cast_nullable_to_non_nullable
                      as int,
            reviews: null == reviews
                ? _value.reviews
                : reviews // ignore: cast_nullable_to_non_nullable
                      as List<ClassifiedReview>,
            insights: freezed == insights
                ? _value.insights
                : insights // ignore: cast_nullable_to_non_nullable
                      as ProductInsights?,
            appName: freezed == appName
                ? _value.appName
                : appName // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of AnalysisSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProductInsightsCopyWith<$Res>? get insights {
    if (_value.insights == null) {
      return null;
    }

    return $ProductInsightsCopyWith<$Res>(_value.insights!, (value) {
      return _then(_value.copyWith(insights: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AnalysisSessionImplCopyWith<$Res>
    implements $AnalysisSessionCopyWith<$Res> {
  factory _$$AnalysisSessionImplCopyWith(
    _$AnalysisSessionImpl value,
    $Res Function(_$AnalysisSessionImpl) then,
  ) = __$$AnalysisSessionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    DateTime createdAt,
    SessionStatus status,
    int reviewCount,
    List<ClassifiedReview> reviews,
    ProductInsights? insights,
    String? appName,
  });

  @override
  $ProductInsightsCopyWith<$Res>? get insights;
}

/// @nodoc
class __$$AnalysisSessionImplCopyWithImpl<$Res>
    extends _$AnalysisSessionCopyWithImpl<$Res, _$AnalysisSessionImpl>
    implements _$$AnalysisSessionImplCopyWith<$Res> {
  __$$AnalysisSessionImplCopyWithImpl(
    _$AnalysisSessionImpl _value,
    $Res Function(_$AnalysisSessionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AnalysisSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? status = null,
    Object? reviewCount = null,
    Object? reviews = null,
    Object? insights = freezed,
    Object? appName = freezed,
  }) {
    return _then(
      _$AnalysisSessionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as SessionStatus,
        reviewCount: null == reviewCount
            ? _value.reviewCount
            : reviewCount // ignore: cast_nullable_to_non_nullable
                  as int,
        reviews: null == reviews
            ? _value._reviews
            : reviews // ignore: cast_nullable_to_non_nullable
                  as List<ClassifiedReview>,
        insights: freezed == insights
            ? _value.insights
            : insights // ignore: cast_nullable_to_non_nullable
                  as ProductInsights?,
        appName: freezed == appName
            ? _value.appName
            : appName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalysisSessionImpl implements _AnalysisSession {
  const _$AnalysisSessionImpl({
    required this.id,
    required this.createdAt,
    required this.status,
    required this.reviewCount,
    final List<ClassifiedReview> reviews = const [],
    this.insights,
    this.appName,
  }) : _reviews = reviews;

  factory _$AnalysisSessionImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnalysisSessionImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime createdAt;
  @override
  final SessionStatus status;
  @override
  final int reviewCount;
  final List<ClassifiedReview> _reviews;
  @override
  @JsonKey()
  List<ClassifiedReview> get reviews {
    if (_reviews is EqualUnmodifiableListView) return _reviews;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reviews);
  }

  @override
  final ProductInsights? insights;
  @override
  final String? appName;

  @override
  String toString() {
    return 'AnalysisSession(id: $id, createdAt: $createdAt, status: $status, reviewCount: $reviewCount, reviews: $reviews, insights: $insights, appName: $appName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalysisSessionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.reviewCount, reviewCount) ||
                other.reviewCount == reviewCount) &&
            const DeepCollectionEquality().equals(other._reviews, _reviews) &&
            (identical(other.insights, insights) ||
                other.insights == insights) &&
            (identical(other.appName, appName) || other.appName == appName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    createdAt,
    status,
    reviewCount,
    const DeepCollectionEquality().hash(_reviews),
    insights,
    appName,
  );

  /// Create a copy of AnalysisSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalysisSessionImplCopyWith<_$AnalysisSessionImpl> get copyWith =>
      __$$AnalysisSessionImplCopyWithImpl<_$AnalysisSessionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalysisSessionImplToJson(this);
  }
}

abstract class _AnalysisSession implements AnalysisSession {
  const factory _AnalysisSession({
    required final String id,
    required final DateTime createdAt,
    required final SessionStatus status,
    required final int reviewCount,
    final List<ClassifiedReview> reviews,
    final ProductInsights? insights,
    final String? appName,
  }) = _$AnalysisSessionImpl;

  factory _AnalysisSession.fromJson(Map<String, dynamic> json) =
      _$AnalysisSessionImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get createdAt;
  @override
  SessionStatus get status;
  @override
  int get reviewCount;
  @override
  List<ClassifiedReview> get reviews;
  @override
  ProductInsights? get insights;
  @override
  String? get appName;

  /// Create a copy of AnalysisSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalysisSessionImplCopyWith<_$AnalysisSessionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
