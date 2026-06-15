// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'theme_group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ThemeGroup _$ThemeGroupFromJson(Map<String, dynamic> json) {
  return _ThemeGroup.fromJson(json);
}

/// @nodoc
mixin _$ThemeGroup {
  String get theme => throw _privateConstructorUsedError;
  ReviewCategory get category => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;
  int get maxSeverity => throw _privateConstructorUsedError;
  double get avgSeverity => throw _privateConstructorUsedError;
  List<String> get reviewIds => throw _privateConstructorUsedError;

  /// Serializes this ThemeGroup to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ThemeGroup
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ThemeGroupCopyWith<ThemeGroup> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ThemeGroupCopyWith<$Res> {
  factory $ThemeGroupCopyWith(
    ThemeGroup value,
    $Res Function(ThemeGroup) then,
  ) = _$ThemeGroupCopyWithImpl<$Res, ThemeGroup>;
  @useResult
  $Res call({
    String theme,
    ReviewCategory category,
    int count,
    int maxSeverity,
    double avgSeverity,
    List<String> reviewIds,
  });
}

/// @nodoc
class _$ThemeGroupCopyWithImpl<$Res, $Val extends ThemeGroup>
    implements $ThemeGroupCopyWith<$Res> {
  _$ThemeGroupCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ThemeGroup
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? theme = null,
    Object? category = null,
    Object? count = null,
    Object? maxSeverity = null,
    Object? avgSeverity = null,
    Object? reviewIds = null,
  }) {
    return _then(
      _value.copyWith(
            theme: null == theme
                ? _value.theme
                : theme // ignore: cast_nullable_to_non_nullable
                      as String,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as ReviewCategory,
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
            maxSeverity: null == maxSeverity
                ? _value.maxSeverity
                : maxSeverity // ignore: cast_nullable_to_non_nullable
                      as int,
            avgSeverity: null == avgSeverity
                ? _value.avgSeverity
                : avgSeverity // ignore: cast_nullable_to_non_nullable
                      as double,
            reviewIds: null == reviewIds
                ? _value.reviewIds
                : reviewIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ThemeGroupImplCopyWith<$Res>
    implements $ThemeGroupCopyWith<$Res> {
  factory _$$ThemeGroupImplCopyWith(
    _$ThemeGroupImpl value,
    $Res Function(_$ThemeGroupImpl) then,
  ) = __$$ThemeGroupImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String theme,
    ReviewCategory category,
    int count,
    int maxSeverity,
    double avgSeverity,
    List<String> reviewIds,
  });
}

/// @nodoc
class __$$ThemeGroupImplCopyWithImpl<$Res>
    extends _$ThemeGroupCopyWithImpl<$Res, _$ThemeGroupImpl>
    implements _$$ThemeGroupImplCopyWith<$Res> {
  __$$ThemeGroupImplCopyWithImpl(
    _$ThemeGroupImpl _value,
    $Res Function(_$ThemeGroupImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ThemeGroup
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? theme = null,
    Object? category = null,
    Object? count = null,
    Object? maxSeverity = null,
    Object? avgSeverity = null,
    Object? reviewIds = null,
  }) {
    return _then(
      _$ThemeGroupImpl(
        theme: null == theme
            ? _value.theme
            : theme // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as ReviewCategory,
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
        maxSeverity: null == maxSeverity
            ? _value.maxSeverity
            : maxSeverity // ignore: cast_nullable_to_non_nullable
                  as int,
        avgSeverity: null == avgSeverity
            ? _value.avgSeverity
            : avgSeverity // ignore: cast_nullable_to_non_nullable
                  as double,
        reviewIds: null == reviewIds
            ? _value._reviewIds
            : reviewIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ThemeGroupImpl implements _ThemeGroup {
  const _$ThemeGroupImpl({
    required this.theme,
    required this.category,
    required this.count,
    required this.maxSeverity,
    required this.avgSeverity,
    required final List<String> reviewIds,
  }) : _reviewIds = reviewIds;

  factory _$ThemeGroupImpl.fromJson(Map<String, dynamic> json) =>
      _$$ThemeGroupImplFromJson(json);

  @override
  final String theme;
  @override
  final ReviewCategory category;
  @override
  final int count;
  @override
  final int maxSeverity;
  @override
  final double avgSeverity;
  final List<String> _reviewIds;
  @override
  List<String> get reviewIds {
    if (_reviewIds is EqualUnmodifiableListView) return _reviewIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reviewIds);
  }

  @override
  String toString() {
    return 'ThemeGroup(theme: $theme, category: $category, count: $count, maxSeverity: $maxSeverity, avgSeverity: $avgSeverity, reviewIds: $reviewIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ThemeGroupImpl &&
            (identical(other.theme, theme) || other.theme == theme) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.maxSeverity, maxSeverity) ||
                other.maxSeverity == maxSeverity) &&
            (identical(other.avgSeverity, avgSeverity) ||
                other.avgSeverity == avgSeverity) &&
            const DeepCollectionEquality().equals(
              other._reviewIds,
              _reviewIds,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    theme,
    category,
    count,
    maxSeverity,
    avgSeverity,
    const DeepCollectionEquality().hash(_reviewIds),
  );

  /// Create a copy of ThemeGroup
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ThemeGroupImplCopyWith<_$ThemeGroupImpl> get copyWith =>
      __$$ThemeGroupImplCopyWithImpl<_$ThemeGroupImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ThemeGroupImplToJson(this);
  }
}

abstract class _ThemeGroup implements ThemeGroup {
  const factory _ThemeGroup({
    required final String theme,
    required final ReviewCategory category,
    required final int count,
    required final int maxSeverity,
    required final double avgSeverity,
    required final List<String> reviewIds,
  }) = _$ThemeGroupImpl;

  factory _ThemeGroup.fromJson(Map<String, dynamic> json) =
      _$ThemeGroupImpl.fromJson;

  @override
  String get theme;
  @override
  ReviewCategory get category;
  @override
  int get count;
  @override
  int get maxSeverity;
  @override
  double get avgSeverity;
  @override
  List<String> get reviewIds;

  /// Create a copy of ThemeGroup
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ThemeGroupImplCopyWith<_$ThemeGroupImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
