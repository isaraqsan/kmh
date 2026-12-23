// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tour_session_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TourSessionModel {
  String get id;
  DateTime get startedAt;
  DateTime? get endedAt;
  String get status;

  /// Create a copy of TourSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TourSessionModelCopyWith<TourSessionModel> get copyWith =>
      _$TourSessionModelCopyWithImpl<TourSessionModel>(
          this as TourSessionModel, _$identity);

  /// Serializes this TourSessionModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as TourSessionModel;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TourSessionModel &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.startedAt, _this.startedAt) ||
                other.startedAt == _this.startedAt) &&
            (identical(other.endedAt, _this.endedAt) ||
                other.endedAt == _this.endedAt) &&
            (identical(other.status, _this.status) ||
                other.status == _this.status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as TourSessionModel;
    return Object.hash(
        runtimeType, _this.id, _this.startedAt, _this.endedAt, _this.status);
  }

  @override
  String toString() {
    final _this = this as TourSessionModel;
    return 'TourSessionModel(id: ${_this.id}, startedAt: ${_this.startedAt}, endedAt: ${_this.endedAt}, status: ${_this.status})';
  }
}

/// @nodoc
abstract mixin class $TourSessionModelCopyWith<$Res> {
  factory $TourSessionModelCopyWith(
          TourSessionModel value, $Res Function(TourSessionModel) _then) =
      _$TourSessionModelCopyWithImpl;
  @useResult
  $Res call({String id, DateTime startedAt, DateTime? endedAt, String status});
}

/// @nodoc
class _$TourSessionModelCopyWithImpl<$Res>
    implements $TourSessionModelCopyWith<$Res> {
  _$TourSessionModelCopyWithImpl(this._self, this._then);

  final TourSessionModel _self;
  final $Res Function(TourSessionModel) _then;

  /// Create a copy of TourSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? startedAt = null,
    Object? endedAt = freezed,
    Object? status = null,
  }) {
    return _then(TourSessionModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      startedAt: null == startedAt
          ? _self.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endedAt: freezed == endedAt
          ? _self.endedAt
          : endedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [TourSessionModel].
extension TourSessionModelPatterns on TourSessionModel {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_TourSessionModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TourSessionModel() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_TourSessionModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TourSessionModel():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_TourSessionModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TourSessionModel() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id, DateTime startedAt, DateTime? endedAt, String status)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TourSessionModel() when $default != null:
        return $default(_that.id, _that.startedAt, _that.endedAt, _that.status);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id, DateTime startedAt, DateTime? endedAt, String status)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TourSessionModel():
        return $default(_that.id, _that.startedAt, _that.endedAt, _that.status);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id, DateTime startedAt, DateTime? endedAt, String status)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TourSessionModel() when $default != null:
        return $default(_that.id, _that.startedAt, _that.endedAt, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _TourSessionModel extends TourSessionModel {
  const _TourSessionModel(
      {required this.id,
      required this.startedAt,
      this.endedAt,
      required this.status})
      : super._();
  factory _TourSessionModel.fromJson(Map<String, dynamic> json) =>
      _$TourSessionModelFromJson(json);

  @override
  final String id;
  @override
  final DateTime startedAt;
  @override
  final DateTime? endedAt;
  @override
  final String status;

  /// Create a copy of TourSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TourSessionModelCopyWith<_TourSessionModel> get copyWith =>
      __$TourSessionModelCopyWithImpl<_TourSessionModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TourSessionModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TourSessionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.endedAt, endedAt) || other.endedAt == endedAt) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, id, startedAt, endedAt, status);
  }

  @override
  String toString() {
    return 'TourSessionModel(id: $id, startedAt: $startedAt, endedAt: $endedAt, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$TourSessionModelCopyWith<$Res>
    implements $TourSessionModelCopyWith<$Res> {
  factory _$TourSessionModelCopyWith(
          _TourSessionModel value, $Res Function(_TourSessionModel) _then) =
      __$TourSessionModelCopyWithImpl;
  @override
  @useResult
  $Res call({String id, DateTime startedAt, DateTime? endedAt, String status});
}

/// @nodoc
class __$TourSessionModelCopyWithImpl<$Res>
    implements _$TourSessionModelCopyWith<$Res> {
  __$TourSessionModelCopyWithImpl(this._self, this._then);

  final _TourSessionModel _self;
  final $Res Function(_TourSessionModel) _then;

  /// Create a copy of TourSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? startedAt = null,
    Object? endedAt = freezed,
    Object? status = null,
  }) {
    return _then(_TourSessionModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      startedAt: null == startedAt
          ? _self.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endedAt: freezed == endedAt
          ? _self.endedAt
          : endedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
