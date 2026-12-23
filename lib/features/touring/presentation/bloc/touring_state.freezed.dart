// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'touring_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TouringState {
  TouringStatus get status;
  TourSession? get session;
  TrackPoint? get latestPoint;
  TourStats get stats;
  List<TrackPoint> get routePoints;
  String? get errorMessage;
  bool get canOpenSettings;
  String? get exportedPath;

  /// Create a copy of TouringState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TouringStateCopyWith<TouringState> get copyWith =>
      _$TouringStateCopyWithImpl<TouringState>(
          this as TouringState, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as TouringState;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TouringState &&
            (identical(other.status, _this.status) ||
                other.status == _this.status) &&
            (identical(other.session, _this.session) ||
                other.session == _this.session) &&
            (identical(other.latestPoint, _this.latestPoint) ||
                other.latestPoint == _this.latestPoint) &&
            (identical(other.stats, _this.stats) ||
                other.stats == _this.stats) &&
            const DeepCollectionEquality()
                .equals(other.routePoints, _this.routePoints) &&
            (identical(other.errorMessage, _this.errorMessage) ||
                other.errorMessage == _this.errorMessage) &&
            (identical(other.canOpenSettings, _this.canOpenSettings) ||
                other.canOpenSettings == _this.canOpenSettings) &&
            (identical(other.exportedPath, _this.exportedPath) ||
                other.exportedPath == _this.exportedPath));
  }

  @override
  int get hashCode {
    final _this = this as TouringState;
    return Object.hash(
        runtimeType,
        _this.status,
        _this.session,
        _this.latestPoint,
        _this.stats,
        const DeepCollectionEquality().hash(_this.routePoints),
        _this.errorMessage,
        _this.canOpenSettings,
        _this.exportedPath);
  }

  @override
  String toString() {
    final _this = this as TouringState;
    return 'TouringState(status: ${_this.status}, session: ${_this.session}, latestPoint: ${_this.latestPoint}, stats: ${_this.stats}, routePoints: ${_this.routePoints}, errorMessage: ${_this.errorMessage}, canOpenSettings: ${_this.canOpenSettings}, exportedPath: ${_this.exportedPath})';
  }
}

/// @nodoc
abstract mixin class $TouringStateCopyWith<$Res> {
  factory $TouringStateCopyWith(
          TouringState value, $Res Function(TouringState) _then) =
      _$TouringStateCopyWithImpl;
  @useResult
  $Res call(
      {TouringStatus status,
      TourSession? session,
      TrackPoint? latestPoint,
      TourStats stats,
      List<TrackPoint> routePoints,
      String? errorMessage,
      bool canOpenSettings,
      String? exportedPath});
}

/// @nodoc
class _$TouringStateCopyWithImpl<$Res> implements $TouringStateCopyWith<$Res> {
  _$TouringStateCopyWithImpl(this._self, this._then);

  final TouringState _self;
  final $Res Function(TouringState) _then;

  /// Create a copy of TouringState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? session = freezed,
    Object? latestPoint = freezed,
    Object? stats = null,
    Object? routePoints = null,
    Object? errorMessage = freezed,
    Object? canOpenSettings = null,
    Object? exportedPath = freezed,
  }) {
    return _then(TouringState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as TouringStatus,
      session: freezed == session
          ? _self.session
          : session // ignore: cast_nullable_to_non_nullable
              as TourSession?,
      latestPoint: freezed == latestPoint
          ? _self.latestPoint
          : latestPoint // ignore: cast_nullable_to_non_nullable
              as TrackPoint?,
      stats: null == stats
          ? _self.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as TourStats,
      routePoints: null == routePoints
          ? _self.routePoints
          : routePoints // ignore: cast_nullable_to_non_nullable
              as List<TrackPoint>,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      canOpenSettings: null == canOpenSettings
          ? _self.canOpenSettings
          : canOpenSettings // ignore: cast_nullable_to_non_nullable
              as bool,
      exportedPath: freezed == exportedPath
          ? _self.exportedPath
          : exportedPath // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [TouringState].
extension TouringStatePatterns on TouringState {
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
    TResult Function(_TouringState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TouringState() when $default != null:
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
    TResult Function(_TouringState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TouringState():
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
    TResult? Function(_TouringState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TouringState() when $default != null:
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
            TouringStatus status,
            TourSession? session,
            TrackPoint? latestPoint,
            TourStats stats,
            List<TrackPoint> routePoints,
            String? errorMessage,
            bool canOpenSettings,
            String? exportedPath)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TouringState() when $default != null:
        return $default(
            _that.status,
            _that.session,
            _that.latestPoint,
            _that.stats,
            _that.routePoints,
            _that.errorMessage,
            _that.canOpenSettings,
            _that.exportedPath);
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
            TouringStatus status,
            TourSession? session,
            TrackPoint? latestPoint,
            TourStats stats,
            List<TrackPoint> routePoints,
            String? errorMessage,
            bool canOpenSettings,
            String? exportedPath)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TouringState():
        return $default(
            _that.status,
            _that.session,
            _that.latestPoint,
            _that.stats,
            _that.routePoints,
            _that.errorMessage,
            _that.canOpenSettings,
            _that.exportedPath);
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
            TouringStatus status,
            TourSession? session,
            TrackPoint? latestPoint,
            TourStats stats,
            List<TrackPoint> routePoints,
            String? errorMessage,
            bool canOpenSettings,
            String? exportedPath)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TouringState() when $default != null:
        return $default(
            _that.status,
            _that.session,
            _that.latestPoint,
            _that.stats,
            _that.routePoints,
            _that.errorMessage,
            _that.canOpenSettings,
            _that.exportedPath);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TouringState implements TouringState {
  const _TouringState(
      {this.status = TouringStatus.idle,
      this.session,
      this.latestPoint,
      this.stats = const TourStats(
          distanceKm: 0,
          duration: Duration.zero,
          movingDuration: Duration.zero,
          averageKmh: 0,
          maxKmh: 0),
      List<TrackPoint> routePoints = const <TrackPoint>[],
      this.errorMessage,
      this.canOpenSettings = false,
      this.exportedPath})
      : _routePoints = routePoints;

  @override
  @JsonKey()
  final TouringStatus status;
  @override
  final TourSession? session;
  @override
  final TrackPoint? latestPoint;
  @override
  @JsonKey()
  final TourStats stats;
  final List<TrackPoint> _routePoints;
  @override
  @JsonKey()
  List<TrackPoint> get routePoints {
    if (_routePoints is EqualUnmodifiableListView) return _routePoints;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_routePoints);
  }

  @override
  final String? errorMessage;
  @override
  @JsonKey()
  final bool canOpenSettings;
  @override
  final String? exportedPath;

  /// Create a copy of TouringState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TouringStateCopyWith<_TouringState> get copyWith =>
      __$TouringStateCopyWithImpl<_TouringState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TouringState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.session, session) || other.session == session) &&
            (identical(other.latestPoint, latestPoint) ||
                other.latestPoint == latestPoint) &&
            (identical(other.stats, stats) || other.stats == stats) &&
            const DeepCollectionEquality()
                .equals(other.routePoints, _routePoints) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.canOpenSettings, canOpenSettings) ||
                other.canOpenSettings == canOpenSettings) &&
            (identical(other.exportedPath, exportedPath) ||
                other.exportedPath == exportedPath));
  }

  @override
  int get hashCode {
    return Object.hash(
        runtimeType,
        status,
        session,
        latestPoint,
        stats,
        const DeepCollectionEquality().hash(_routePoints),
        errorMessage,
        canOpenSettings,
        exportedPath);
  }

  @override
  String toString() {
    return 'TouringState(status: $status, session: $session, latestPoint: $latestPoint, stats: $stats, routePoints: $routePoints, errorMessage: $errorMessage, canOpenSettings: $canOpenSettings, exportedPath: $exportedPath)';
  }
}

/// @nodoc
abstract mixin class _$TouringStateCopyWith<$Res>
    implements $TouringStateCopyWith<$Res> {
  factory _$TouringStateCopyWith(
          _TouringState value, $Res Function(_TouringState) _then) =
      __$TouringStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {TouringStatus status,
      TourSession? session,
      TrackPoint? latestPoint,
      TourStats stats,
      List<TrackPoint> routePoints,
      String? errorMessage,
      bool canOpenSettings,
      String? exportedPath});
}

/// @nodoc
class __$TouringStateCopyWithImpl<$Res>
    implements _$TouringStateCopyWith<$Res> {
  __$TouringStateCopyWithImpl(this._self, this._then);

  final _TouringState _self;
  final $Res Function(_TouringState) _then;

  /// Create a copy of TouringState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? session = freezed,
    Object? latestPoint = freezed,
    Object? stats = null,
    Object? routePoints = null,
    Object? errorMessage = freezed,
    Object? canOpenSettings = null,
    Object? exportedPath = freezed,
  }) {
    return _then(_TouringState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as TouringStatus,
      session: freezed == session
          ? _self.session
          : session // ignore: cast_nullable_to_non_nullable
              as TourSession?,
      latestPoint: freezed == latestPoint
          ? _self.latestPoint
          : latestPoint // ignore: cast_nullable_to_non_nullable
              as TrackPoint?,
      stats: null == stats
          ? _self.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as TourStats,
      routePoints: null == routePoints
          ? _self._routePoints
          : routePoints // ignore: cast_nullable_to_non_nullable
              as List<TrackPoint>,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      canOpenSettings: null == canOpenSettings
          ? _self.canOpenSettings
          : canOpenSettings // ignore: cast_nullable_to_non_nullable
              as bool,
      exportedPath: freezed == exportedPath
          ? _self.exportedPath
          : exportedPath // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
