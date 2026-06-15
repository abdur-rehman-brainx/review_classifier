// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_insights.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

InsightRecommendation _$InsightRecommendationFromJson(
  Map<String, dynamic> json,
) {
  return _InsightRecommendation.fromJson(json);
}

/// @nodoc
mixin _$InsightRecommendation {
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get priority => throw _privateConstructorUsedError;

  /// Serializes this InsightRecommendation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InsightRecommendation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InsightRecommendationCopyWith<InsightRecommendation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InsightRecommendationCopyWith<$Res> {
  factory $InsightRecommendationCopyWith(
    InsightRecommendation value,
    $Res Function(InsightRecommendation) then,
  ) = _$InsightRecommendationCopyWithImpl<$Res, InsightRecommendation>;
  @useResult
  $Res call({String title, String description, String priority});
}

/// @nodoc
class _$InsightRecommendationCopyWithImpl<
  $Res,
  $Val extends InsightRecommendation
>
    implements $InsightRecommendationCopyWith<$Res> {
  _$InsightRecommendationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InsightRecommendation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = null,
    Object? priority = null,
  }) {
    return _then(
      _value.copyWith(
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            priority: null == priority
                ? _value.priority
                : priority // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$InsightRecommendationImplCopyWith<$Res>
    implements $InsightRecommendationCopyWith<$Res> {
  factory _$$InsightRecommendationImplCopyWith(
    _$InsightRecommendationImpl value,
    $Res Function(_$InsightRecommendationImpl) then,
  ) = __$$InsightRecommendationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, String description, String priority});
}

/// @nodoc
class __$$InsightRecommendationImplCopyWithImpl<$Res>
    extends
        _$InsightRecommendationCopyWithImpl<$Res, _$InsightRecommendationImpl>
    implements _$$InsightRecommendationImplCopyWith<$Res> {
  __$$InsightRecommendationImplCopyWithImpl(
    _$InsightRecommendationImpl _value,
    $Res Function(_$InsightRecommendationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of InsightRecommendation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = null,
    Object? priority = null,
  }) {
    return _then(
      _$InsightRecommendationImpl(
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        priority: null == priority
            ? _value.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$InsightRecommendationImpl implements _InsightRecommendation {
  const _$InsightRecommendationImpl({
    required this.title,
    required this.description,
    required this.priority,
  });

  factory _$InsightRecommendationImpl.fromJson(Map<String, dynamic> json) =>
      _$$InsightRecommendationImplFromJson(json);

  @override
  final String title;
  @override
  final String description;
  @override
  final String priority;

  @override
  String toString() {
    return 'InsightRecommendation(title: $title, description: $description, priority: $priority)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InsightRecommendationImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.priority, priority) ||
                other.priority == priority));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, description, priority);

  /// Create a copy of InsightRecommendation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InsightRecommendationImplCopyWith<_$InsightRecommendationImpl>
  get copyWith =>
      __$$InsightRecommendationImplCopyWithImpl<_$InsightRecommendationImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$InsightRecommendationImplToJson(this);
  }
}

abstract class _InsightRecommendation implements InsightRecommendation {
  const factory _InsightRecommendation({
    required final String title,
    required final String description,
    required final String priority,
  }) = _$InsightRecommendationImpl;

  factory _InsightRecommendation.fromJson(Map<String, dynamic> json) =
      _$InsightRecommendationImpl.fromJson;

  @override
  String get title;
  @override
  String get description;
  @override
  String get priority;

  /// Create a copy of InsightRecommendation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InsightRecommendationImplCopyWith<_$InsightRecommendationImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SentimentPercentages _$SentimentPercentagesFromJson(Map<String, dynamic> json) {
  return _SentimentPercentages.fromJson(json);
}

/// @nodoc
mixin _$SentimentPercentages {
  @JsonKey(name: 'negative')
  double get negative => throw _privateConstructorUsedError;
  @JsonKey(name: 'neutral')
  double get neutral => throw _privateConstructorUsedError;
  @JsonKey(name: 'positive')
  double get positive => throw _privateConstructorUsedError;

  /// Serializes this SentimentPercentages to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SentimentPercentages
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SentimentPercentagesCopyWith<SentimentPercentages> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SentimentPercentagesCopyWith<$Res> {
  factory $SentimentPercentagesCopyWith(
    SentimentPercentages value,
    $Res Function(SentimentPercentages) then,
  ) = _$SentimentPercentagesCopyWithImpl<$Res, SentimentPercentages>;
  @useResult
  $Res call({
    @JsonKey(name: 'negative') double negative,
    @JsonKey(name: 'neutral') double neutral,
    @JsonKey(name: 'positive') double positive,
  });
}

/// @nodoc
class _$SentimentPercentagesCopyWithImpl<
  $Res,
  $Val extends SentimentPercentages
>
    implements $SentimentPercentagesCopyWith<$Res> {
  _$SentimentPercentagesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SentimentPercentages
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? negative = null,
    Object? neutral = null,
    Object? positive = null,
  }) {
    return _then(
      _value.copyWith(
            negative: null == negative
                ? _value.negative
                : negative // ignore: cast_nullable_to_non_nullable
                      as double,
            neutral: null == neutral
                ? _value.neutral
                : neutral // ignore: cast_nullable_to_non_nullable
                      as double,
            positive: null == positive
                ? _value.positive
                : positive // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SentimentPercentagesImplCopyWith<$Res>
    implements $SentimentPercentagesCopyWith<$Res> {
  factory _$$SentimentPercentagesImplCopyWith(
    _$SentimentPercentagesImpl value,
    $Res Function(_$SentimentPercentagesImpl) then,
  ) = __$$SentimentPercentagesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'negative') double negative,
    @JsonKey(name: 'neutral') double neutral,
    @JsonKey(name: 'positive') double positive,
  });
}

/// @nodoc
class __$$SentimentPercentagesImplCopyWithImpl<$Res>
    extends _$SentimentPercentagesCopyWithImpl<$Res, _$SentimentPercentagesImpl>
    implements _$$SentimentPercentagesImplCopyWith<$Res> {
  __$$SentimentPercentagesImplCopyWithImpl(
    _$SentimentPercentagesImpl _value,
    $Res Function(_$SentimentPercentagesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SentimentPercentages
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? negative = null,
    Object? neutral = null,
    Object? positive = null,
  }) {
    return _then(
      _$SentimentPercentagesImpl(
        negative: null == negative
            ? _value.negative
            : negative // ignore: cast_nullable_to_non_nullable
                  as double,
        neutral: null == neutral
            ? _value.neutral
            : neutral // ignore: cast_nullable_to_non_nullable
                  as double,
        positive: null == positive
            ? _value.positive
            : positive // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SentimentPercentagesImpl implements _SentimentPercentages {
  const _$SentimentPercentagesImpl({
    @JsonKey(name: 'negative') required this.negative,
    @JsonKey(name: 'neutral') required this.neutral,
    @JsonKey(name: 'positive') required this.positive,
  });

  factory _$SentimentPercentagesImpl.fromJson(Map<String, dynamic> json) =>
      _$$SentimentPercentagesImplFromJson(json);

  @override
  @JsonKey(name: 'negative')
  final double negative;
  @override
  @JsonKey(name: 'neutral')
  final double neutral;
  @override
  @JsonKey(name: 'positive')
  final double positive;

  @override
  String toString() {
    return 'SentimentPercentages(negative: $negative, neutral: $neutral, positive: $positive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SentimentPercentagesImpl &&
            (identical(other.negative, negative) ||
                other.negative == negative) &&
            (identical(other.neutral, neutral) || other.neutral == neutral) &&
            (identical(other.positive, positive) ||
                other.positive == positive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, negative, neutral, positive);

  /// Create a copy of SentimentPercentages
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SentimentPercentagesImplCopyWith<_$SentimentPercentagesImpl>
  get copyWith =>
      __$$SentimentPercentagesImplCopyWithImpl<_$SentimentPercentagesImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SentimentPercentagesImplToJson(this);
  }
}

abstract class _SentimentPercentages implements SentimentPercentages {
  const factory _SentimentPercentages({
    @JsonKey(name: 'negative') required final double negative,
    @JsonKey(name: 'neutral') required final double neutral,
    @JsonKey(name: 'positive') required final double positive,
  }) = _$SentimentPercentagesImpl;

  factory _SentimentPercentages.fromJson(Map<String, dynamic> json) =
      _$SentimentPercentagesImpl.fromJson;

  @override
  @JsonKey(name: 'negative')
  double get negative;
  @override
  @JsonKey(name: 'neutral')
  double get neutral;
  @override
  @JsonKey(name: 'positive')
  double get positive;

  /// Create a copy of SentimentPercentages
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SentimentPercentagesImplCopyWith<_$SentimentPercentagesImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ProductInsights _$ProductInsightsFromJson(Map<String, dynamic> json) {
  return _ProductInsights.fromJson(json);
}

/// @nodoc
mixin _$ProductInsights {
  String get sessionId => throw _privateConstructorUsedError;
  String get executiveSummary => throw _privateConstructorUsedError;
  List<InsightRecommendation> get recommendations =>
      throw _privateConstructorUsedError;
  SentimentPercentages get sentimentPercentages =>
      throw _privateConstructorUsedError;
  String? get topCriticalIssue => throw _privateConstructorUsedError;
  String? get topFeatureRequest => throw _privateConstructorUsedError;
  String get promptVersion => throw _privateConstructorUsedError;

  /// Serializes this ProductInsights to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProductInsights
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProductInsightsCopyWith<ProductInsights> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductInsightsCopyWith<$Res> {
  factory $ProductInsightsCopyWith(
    ProductInsights value,
    $Res Function(ProductInsights) then,
  ) = _$ProductInsightsCopyWithImpl<$Res, ProductInsights>;
  @useResult
  $Res call({
    String sessionId,
    String executiveSummary,
    List<InsightRecommendation> recommendations,
    SentimentPercentages sentimentPercentages,
    String? topCriticalIssue,
    String? topFeatureRequest,
    String promptVersion,
  });

  $SentimentPercentagesCopyWith<$Res> get sentimentPercentages;
}

/// @nodoc
class _$ProductInsightsCopyWithImpl<$Res, $Val extends ProductInsights>
    implements $ProductInsightsCopyWith<$Res> {
  _$ProductInsightsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProductInsights
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? executiveSummary = null,
    Object? recommendations = null,
    Object? sentimentPercentages = null,
    Object? topCriticalIssue = freezed,
    Object? topFeatureRequest = freezed,
    Object? promptVersion = null,
  }) {
    return _then(
      _value.copyWith(
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as String,
            executiveSummary: null == executiveSummary
                ? _value.executiveSummary
                : executiveSummary // ignore: cast_nullable_to_non_nullable
                      as String,
            recommendations: null == recommendations
                ? _value.recommendations
                : recommendations // ignore: cast_nullable_to_non_nullable
                      as List<InsightRecommendation>,
            sentimentPercentages: null == sentimentPercentages
                ? _value.sentimentPercentages
                : sentimentPercentages // ignore: cast_nullable_to_non_nullable
                      as SentimentPercentages,
            topCriticalIssue: freezed == topCriticalIssue
                ? _value.topCriticalIssue
                : topCriticalIssue // ignore: cast_nullable_to_non_nullable
                      as String?,
            topFeatureRequest: freezed == topFeatureRequest
                ? _value.topFeatureRequest
                : topFeatureRequest // ignore: cast_nullable_to_non_nullable
                      as String?,
            promptVersion: null == promptVersion
                ? _value.promptVersion
                : promptVersion // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }

  /// Create a copy of ProductInsights
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SentimentPercentagesCopyWith<$Res> get sentimentPercentages {
    return $SentimentPercentagesCopyWith<$Res>(_value.sentimentPercentages, (
      value,
    ) {
      return _then(_value.copyWith(sentimentPercentages: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProductInsightsImplCopyWith<$Res>
    implements $ProductInsightsCopyWith<$Res> {
  factory _$$ProductInsightsImplCopyWith(
    _$ProductInsightsImpl value,
    $Res Function(_$ProductInsightsImpl) then,
  ) = __$$ProductInsightsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String sessionId,
    String executiveSummary,
    List<InsightRecommendation> recommendations,
    SentimentPercentages sentimentPercentages,
    String? topCriticalIssue,
    String? topFeatureRequest,
    String promptVersion,
  });

  @override
  $SentimentPercentagesCopyWith<$Res> get sentimentPercentages;
}

/// @nodoc
class __$$ProductInsightsImplCopyWithImpl<$Res>
    extends _$ProductInsightsCopyWithImpl<$Res, _$ProductInsightsImpl>
    implements _$$ProductInsightsImplCopyWith<$Res> {
  __$$ProductInsightsImplCopyWithImpl(
    _$ProductInsightsImpl _value,
    $Res Function(_$ProductInsightsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProductInsights
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? executiveSummary = null,
    Object? recommendations = null,
    Object? sentimentPercentages = null,
    Object? topCriticalIssue = freezed,
    Object? topFeatureRequest = freezed,
    Object? promptVersion = null,
  }) {
    return _then(
      _$ProductInsightsImpl(
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as String,
        executiveSummary: null == executiveSummary
            ? _value.executiveSummary
            : executiveSummary // ignore: cast_nullable_to_non_nullable
                  as String,
        recommendations: null == recommendations
            ? _value._recommendations
            : recommendations // ignore: cast_nullable_to_non_nullable
                  as List<InsightRecommendation>,
        sentimentPercentages: null == sentimentPercentages
            ? _value.sentimentPercentages
            : sentimentPercentages // ignore: cast_nullable_to_non_nullable
                  as SentimentPercentages,
        topCriticalIssue: freezed == topCriticalIssue
            ? _value.topCriticalIssue
            : topCriticalIssue // ignore: cast_nullable_to_non_nullable
                  as String?,
        topFeatureRequest: freezed == topFeatureRequest
            ? _value.topFeatureRequest
            : topFeatureRequest // ignore: cast_nullable_to_non_nullable
                  as String?,
        promptVersion: null == promptVersion
            ? _value.promptVersion
            : promptVersion // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductInsightsImpl implements _ProductInsights {
  const _$ProductInsightsImpl({
    required this.sessionId,
    required this.executiveSummary,
    required final List<InsightRecommendation> recommendations,
    required this.sentimentPercentages,
    this.topCriticalIssue,
    this.topFeatureRequest,
    this.promptVersion = 'v1',
  }) : _recommendations = recommendations;

  factory _$ProductInsightsImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductInsightsImplFromJson(json);

  @override
  final String sessionId;
  @override
  final String executiveSummary;
  final List<InsightRecommendation> _recommendations;
  @override
  List<InsightRecommendation> get recommendations {
    if (_recommendations is EqualUnmodifiableListView) return _recommendations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recommendations);
  }

  @override
  final SentimentPercentages sentimentPercentages;
  @override
  final String? topCriticalIssue;
  @override
  final String? topFeatureRequest;
  @override
  @JsonKey()
  final String promptVersion;

  @override
  String toString() {
    return 'ProductInsights(sessionId: $sessionId, executiveSummary: $executiveSummary, recommendations: $recommendations, sentimentPercentages: $sentimentPercentages, topCriticalIssue: $topCriticalIssue, topFeatureRequest: $topFeatureRequest, promptVersion: $promptVersion)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductInsightsImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.executiveSummary, executiveSummary) ||
                other.executiveSummary == executiveSummary) &&
            const DeepCollectionEquality().equals(
              other._recommendations,
              _recommendations,
            ) &&
            (identical(other.sentimentPercentages, sentimentPercentages) ||
                other.sentimentPercentages == sentimentPercentages) &&
            (identical(other.topCriticalIssue, topCriticalIssue) ||
                other.topCriticalIssue == topCriticalIssue) &&
            (identical(other.topFeatureRequest, topFeatureRequest) ||
                other.topFeatureRequest == topFeatureRequest) &&
            (identical(other.promptVersion, promptVersion) ||
                other.promptVersion == promptVersion));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    sessionId,
    executiveSummary,
    const DeepCollectionEquality().hash(_recommendations),
    sentimentPercentages,
    topCriticalIssue,
    topFeatureRequest,
    promptVersion,
  );

  /// Create a copy of ProductInsights
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductInsightsImplCopyWith<_$ProductInsightsImpl> get copyWith =>
      __$$ProductInsightsImplCopyWithImpl<_$ProductInsightsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductInsightsImplToJson(this);
  }
}

abstract class _ProductInsights implements ProductInsights {
  const factory _ProductInsights({
    required final String sessionId,
    required final String executiveSummary,
    required final List<InsightRecommendation> recommendations,
    required final SentimentPercentages sentimentPercentages,
    final String? topCriticalIssue,
    final String? topFeatureRequest,
    final String promptVersion,
  }) = _$ProductInsightsImpl;

  factory _ProductInsights.fromJson(Map<String, dynamic> json) =
      _$ProductInsightsImpl.fromJson;

  @override
  String get sessionId;
  @override
  String get executiveSummary;
  @override
  List<InsightRecommendation> get recommendations;
  @override
  SentimentPercentages get sentimentPercentages;
  @override
  String? get topCriticalIssue;
  @override
  String? get topFeatureRequest;
  @override
  String get promptVersion;

  /// Create a copy of ProductInsights
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProductInsightsImplCopyWith<_$ProductInsightsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
