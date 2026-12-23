// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'track_point_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrackPointModel {
  String get tourId;
  double get lat;
  double get lng;
  double get speedKmh;
  double get accuracy;
  double get altitude;
  double get heading;
  DateTime get timestamp;

  /// Create a copy of TrackPointModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TrackPointModelCopyWith<TrackPointModel> get copyWith =>
      _$TrackPointModelCopyWithImpl<TrackPointModel>(
          this as TrackPointModel, _$identity);

  /// Serializes this TrackPointModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as TrackPointModel;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TrackPointModel &&
            (identical(other.tourId, _this.tourId) ||
                other.tourId == _this.tourId) &&
            (identical(other.lat, _this.lat) || other.lat == _this.lat) &&
            (identical(other.lng, _this.lng) || other.lng == _this.lng) &&
            (identical(other.speedKmh, _this.speedKmh) ||
                other.speedKmh == _this.speedKmh) &&
            (identical(other.accuracy, _this.accuracy) ||
                other.accuracy == _this.accuracy) &&
            (identical(other.altitude, _this.altitude) ||
                other.altitude == _this.altitude) &&
            (identical(other.heading, _this.heading) ||
                other.heading == _this.heading) &&
            (identical(other.timestamp, _this.timestamp) ||
                other.timestamp == _this.timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as TrackPointModel;
    return Object.hash(
        runtimeType,
        _this.tourId,
        _this.lat,
        _this.lng,
        _this.speedKmh,
        _this.accuracy,
        _this.altitude,
        _this.heading,
        _this.timestamp);
  }

  @override
  String toString() {
    final _this = this as TrackPointModel;
    return 'TrackPointModel(tourId: ${_this.tourId}, lat: ${_this.lat}, lng: ${_this.lng}, speedKmh: ${_this.speedKmh}, accuracy: ${_this.accuracy}, altitude: ${_this.altitude}, heading: ${_this.heading}, timestamp: ${_this.timestamp})';
  }
}

/// @nodoc
abstract mixin class $TrackPointModelCopyWith<$Res> {
  factory $TrackPointModelCopyWith(
          TrackPointModel value, $Res Function(TrackPointModel) _then) =
      _$TrackPointModelCopyWithImpl;
  @useResult
  $Res call(
      {String tourId,
      double lat,
      double lng,
      double speedKmh,
      double accuracy,
      double altitude,
      double heading,
      DateTime timestamp});
}

/// @nodoc
class _$TrackPointModelCopyWithImpl<$Res>
    implements $TrackPointModelCopyWith<$Res> {
  _$TrackPointModelCopyWithImpl(this._self, this._then);

  final TrackPointModel _self;
  final $Res Function(TrackPointModel) _then;

  /// Create a copy of TrackPointModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tourId = null,
    Object? lat = null,
    Object? lng = null,
    Object? speedKmh = null,
    Object? accuracy = null,
    Object? altitude = null,
    Object? heading = null,
    Object? timestamp = null,
  }) {
    return _then(TrackPointModel(
      tourId: null == tourId
          ? _self.tourId
          : tourId // ignore: cast_nullable_to_non_nullable
              as String,
      lat: null == lat
          ? _self.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double,
      lng: null == lng
          ? _self.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double,
      speedKmh: null == speedKmh
          ? _self.speedKmh
          : speedKmh // ignore: cast_nullable_to_non_nullable
              as double,
      accuracy: null == accuracy
          ? _self.accuracy
          : accuracy // ignore: cast_nullable_to_non_nullable
              as double,
      altitude: null == altitude
          ? _self.altitude
          : altitude // ignore: cast_nullable_to_non_nullable
              as double,
      heading: null == heading
          ? _self.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _self.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [TrackPointModel].
extension TrackPointModelPatterns on TrackPointModel {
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
    TResult Function(_TrackPointModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TrackPointModel() when $default != null:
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
    TResult Function(_TrackPointModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TrackPointModel():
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
    TResult? Function(_TrackPointModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TrackPointModel() when $default != null:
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
            String tourId,
            double lat,
            double lng,
            double speedKmh,
            double accuracy,
            double altitude,
            double heading,
            DateTime timestamp)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TrackPointModel() when $default != null:
        return $default(_that.tourId, _that.lat, _that.lng, _that.speedKmh,
            _that.accuracy, _that.altitude, _that.heading, _that.timestamp);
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
            String tourId,
            double lat,
            double lng,
            double speedKmh,
            double accuracy,
            double altitude,
            double heading,
            DateTime timestamp)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TrackPointModel():
        return $default(_that.tourId, _that.lat, _that.lng, _that.speedKmh,
            _that.accuracy, _that.altitude, _that.heading, _that.timestamp);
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
            String tourId,
            double lat,
            double lng,
            double speedKmh,
            double accuracy,
            double altitude,
            double heading,
            DateTime timestamp)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TrackPointModel() when $default != null:
        return $default(_that.tourId, _that.lat, _that.lng, _that.speedKmh,
            _that.accuracy, _that.altitude, _that.heading, _that.timestamp);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _TrackPointModel extends TrackPointModel {
  const _TrackPointModel(
      {required this.tourId,
      required this.lat,
      required this.lng,
      required this.speedKmh,
      required this.accuracy,
      required this.altitude,
      required this.heading,
      required this.timestamp})
      : super._();
  factory _TrackPointModel.fromJson(Map<String, dynamic> json) =>
      _$TrackPointModelFromJson(json);

  @override
  final String tourId;
  @override
  final double lat;
  @override
  final double lng;
  @override
  final double speedKmh;
  @override
  final double accuracy;
  @override
  final double altitude;
  @override
  final double heading;
  @override
  final DateTime timestamp;

  /// Create a copy of TrackPointModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TrackPointModelCopyWith<_TrackPointModel> get copyWith =>
      __$TrackPointModelCopyWithImpl<_TrackPointModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TrackPointModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TrackPointModel &&
            (identical(other.tourId, tourId) || other.tourId == tourId) &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng) &&
            (identical(other.speedKmh, speedKmh) ||
                other.speedKmh == speedKmh) &&
            (identical(other.accuracy, accuracy) ||
                other.accuracy == accuracy) &&
            (identical(other.altitude, altitude) ||
                other.altitude == altitude) &&
            (identical(other.heading, heading) || other.heading == heading) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, tourId, lat, lng, speedKmh, accuracy,
        altitude, heading, timestamp);
  }

  @override
  String toString() {
    return 'TrackPointModel(tourId: $tourId, lat: $lat, lng: $lng, speedKmh: $speedKmh, accuracy: $accuracy, altitude: $altitude, heading: $heading, timestamp: $timestamp)';
  }
}

/// @nodoc
abstract mixin class _$TrackPointModelCopyWith<$Res>
    implements $TrackPointModelCopyWith<$Res> {
  factory _$TrackPointModelCopyWith(
          _TrackPointModel value, $Res Function(_TrackPointModel) _then) =
      __$TrackPointModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String tourId,
      double lat,
      double lng,
      double speedKmh,
      double accuracy,
      double altitude,
      double heading,
      DateTime timestamp});
}

/// @nodoc
class __$TrackPointModelCopyWithImpl<$Res>
    implements _$TrackPointModelCopyWith<$Res> {
  __$TrackPointModelCopyWithImpl(this._self, this._then);

  final _TrackPointModel _self;
  final $Res Function(_TrackPointModel) _then;

  /// Create a copy of TrackPointModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? tourId = null,
    Object? lat = null,
    Object? lng = null,
    Object? speedKmh = null,
    Object? accuracy = null,
    Object? altitude = null,
    Object? heading = null,
    Object? timestamp = null,
  }) {
    return _then(_TrackPointModel(
      tourId: null == tourId
          ? _self.tourId
          : tourId // ignore: cast_nullable_to_non_nullable
              as String,
      lat: null == lat
          ? _self.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double,
      lng: null == lng
          ? _self.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double,
      speedKmh: null == speedKmh
          ? _self.speedKmh
          : speedKmh // ignore: cast_nullable_to_non_nullable
              as double,
      accuracy: null == accuracy
          ? _self.accuracy
          : accuracy // ignore: cast_nullable_to_non_nullable
              as double,
      altitude: null == altitude
          ? _self.altitude
          : altitude // ignore: cast_nullable_to_non_nullable
              as double,
      heading: null == heading
          ? _self.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _self.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
