// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'touring_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TouringEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TouringEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TouringEvent()';
  }
}

/// @nodoc
class $TouringEventCopyWith<$Res> {
  $TouringEventCopyWith(TouringEvent _, $Res Function(TouringEvent) __);
}

/// Adds pattern-matching-related methods to [TouringEvent].
extension TouringEventPatterns on TouringEvent {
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
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TouringStarted value)? started,
    TResult Function(TouringResumed value)? resumed,
    TResult Function(TouringFinished value)? finished,
    TResult Function(TrackingUpdated value)? trackingUpdated,
    TResult Function(TouringExported value)? exported,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TouringStarted() when started != null:
        return started(_that);
      case TouringResumed() when resumed != null:
        return resumed(_that);
      case TouringFinished() when finished != null:
        return finished(_that);
      case TrackingUpdated() when trackingUpdated != null:
        return trackingUpdated(_that);
      case TouringExported() when exported != null:
        return exported(_that);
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
  TResult map<TResult extends Object?>({
    required TResult Function(TouringStarted value) started,
    required TResult Function(TouringResumed value) resumed,
    required TResult Function(TouringFinished value) finished,
    required TResult Function(TrackingUpdated value) trackingUpdated,
    required TResult Function(TouringExported value) exported,
  }) {
    final _that = this;
    switch (_that) {
      case TouringStarted():
        return started(_that);
      case TouringResumed():
        return resumed(_that);
      case TouringFinished():
        return finished(_that);
      case TrackingUpdated():
        return trackingUpdated(_that);
      case TouringExported():
        return exported(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TouringStarted value)? started,
    TResult? Function(TouringResumed value)? resumed,
    TResult? Function(TouringFinished value)? finished,
    TResult? Function(TrackingUpdated value)? trackingUpdated,
    TResult? Function(TouringExported value)? exported,
  }) {
    final _that = this;
    switch (_that) {
      case TouringStarted() when started != null:
        return started(_that);
      case TouringResumed() when resumed != null:
        return resumed(_that);
      case TouringFinished() when finished != null:
        return finished(_that);
      case TrackingUpdated() when trackingUpdated != null:
        return trackingUpdated(_that);
      case TouringExported() when exported != null:
        return exported(_that);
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
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? resumed,
    TResult Function()? finished,
    TResult Function(TourTrackingUpdate update)? trackingUpdated,
    TResult Function(TourExportFormat format)? exported,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TouringStarted() when started != null:
        return started();
      case TouringResumed() when resumed != null:
        return resumed();
      case TouringFinished() when finished != null:
        return finished();
      case TrackingUpdated() when trackingUpdated != null:
        return trackingUpdated(_that.update);
      case TouringExported() when exported != null:
        return exported(_that.format);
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
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() resumed,
    required TResult Function() finished,
    required TResult Function(TourTrackingUpdate update) trackingUpdated,
    required TResult Function(TourExportFormat format) exported,
  }) {
    final _that = this;
    switch (_that) {
      case TouringStarted():
        return started();
      case TouringResumed():
        return resumed();
      case TouringFinished():
        return finished();
      case TrackingUpdated():
        return trackingUpdated(_that.update);
      case TouringExported():
        return exported(_that.format);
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? resumed,
    TResult? Function()? finished,
    TResult? Function(TourTrackingUpdate update)? trackingUpdated,
    TResult? Function(TourExportFormat format)? exported,
  }) {
    final _that = this;
    switch (_that) {
      case TouringStarted() when started != null:
        return started();
      case TouringResumed() when resumed != null:
        return resumed();
      case TouringFinished() when finished != null:
        return finished();
      case TrackingUpdated() when trackingUpdated != null:
        return trackingUpdated(_that.update);
      case TouringExported() when exported != null:
        return exported(_that.format);
      case _:
        return null;
    }
  }
}

/// @nodoc

class TouringStarted implements TouringEvent {
  const TouringStarted();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TouringStarted);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TouringEvent.started()';
  }
}

/// @nodoc

class TouringResumed implements TouringEvent {
  const TouringResumed();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TouringResumed);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TouringEvent.resumed()';
  }
}

/// @nodoc

class TouringFinished implements TouringEvent {
  const TouringFinished();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TouringFinished);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TouringEvent.finished()';
  }
}

/// @nodoc

class TrackingUpdated implements TouringEvent {
  const TrackingUpdated(this.update);

  final TourTrackingUpdate update;

  /// Create a copy of TouringEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TrackingUpdatedCopyWith<TrackingUpdated> get copyWith =>
      _$TrackingUpdatedCopyWithImpl<TrackingUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TrackingUpdated &&
            (identical(other.update, update) || other.update == update));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, update);
  }

  @override
  String toString() {
    return 'TouringEvent.trackingUpdated(update: $update)';
  }
}

/// @nodoc
abstract mixin class $TrackingUpdatedCopyWith<$Res>
    implements $TouringEventCopyWith<$Res> {
  factory $TrackingUpdatedCopyWith(
          TrackingUpdated value, $Res Function(TrackingUpdated) _then) =
      _$TrackingUpdatedCopyWithImpl;
  @useResult
  $Res call({TourTrackingUpdate update});
}

/// @nodoc
class _$TrackingUpdatedCopyWithImpl<$Res>
    implements $TrackingUpdatedCopyWith<$Res> {
  _$TrackingUpdatedCopyWithImpl(this._self, this._then);

  final TrackingUpdated _self;
  final $Res Function(TrackingUpdated) _then;

  /// Create a copy of TouringEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? update = null,
  }) {
    return _then(TrackingUpdated(
      null == update
          ? _self.update
          : update // ignore: cast_nullable_to_non_nullable
              as TourTrackingUpdate,
    ));
  }
}

/// @nodoc

class TouringExported implements TouringEvent {
  const TouringExported(this.format);

  final TourExportFormat format;

  /// Create a copy of TouringEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TouringExportedCopyWith<TouringExported> get copyWith =>
      _$TouringExportedCopyWithImpl<TouringExported>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TouringExported &&
            (identical(other.format, format) || other.format == format));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, format);
  }

  @override
  String toString() {
    return 'TouringEvent.exported(format: $format)';
  }
}

/// @nodoc
abstract mixin class $TouringExportedCopyWith<$Res>
    implements $TouringEventCopyWith<$Res> {
  factory $TouringExportedCopyWith(
          TouringExported value, $Res Function(TouringExported) _then) =
      _$TouringExportedCopyWithImpl;
  @useResult
  $Res call({TourExportFormat format});
}

/// @nodoc
class _$TouringExportedCopyWithImpl<$Res>
    implements $TouringExportedCopyWith<$Res> {
  _$TouringExportedCopyWithImpl(this._self, this._then);

  final TouringExported _self;
  final $Res Function(TouringExported) _then;

  /// Create a copy of TouringEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? format = null,
  }) {
    return _then(TouringExported(
      null == format
          ? _self.format
          : format // ignore: cast_nullable_to_non_nullable
              as TourExportFormat,
    ));
  }
}

// dart format on
