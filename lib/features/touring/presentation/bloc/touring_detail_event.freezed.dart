// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'touring_detail_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TouringDetailEvent {
  String get tourId;

  /// Create a copy of TouringDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TouringDetailEventCopyWith<TouringDetailEvent> get copyWith =>
      _$TouringDetailEventCopyWithImpl<TouringDetailEvent>(
          this as TouringDetailEvent, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as TouringDetailEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TouringDetailEvent &&
            (identical(other.tourId, _this.tourId) ||
                other.tourId == _this.tourId));
  }

  @override
  int get hashCode {
    final _this = this as TouringDetailEvent;
    return Object.hash(runtimeType, _this.tourId);
  }

  @override
  String toString() {
    final _this = this as TouringDetailEvent;
    return 'TouringDetailEvent(tourId: ${_this.tourId})';
  }
}

/// @nodoc
abstract mixin class $TouringDetailEventCopyWith<$Res> {
  factory $TouringDetailEventCopyWith(
          TouringDetailEvent value, $Res Function(TouringDetailEvent) _then) =
      _$TouringDetailEventCopyWithImpl;
  @useResult
  $Res call({String tourId});
}

/// @nodoc
class _$TouringDetailEventCopyWithImpl<$Res>
    implements $TouringDetailEventCopyWith<$Res> {
  _$TouringDetailEventCopyWithImpl(this._self, this._then);

  final TouringDetailEvent _self;
  final $Res Function(TouringDetailEvent) _then;

  /// Create a copy of TouringDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tourId = null,
  }) {
    return _then(_self.copyWith(
      tourId: null == tourId
          ? _self.tourId
          : tourId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [TouringDetailEvent].
extension TouringDetailEventPatterns on TouringDetailEvent {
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
    TResult Function(TouringDetailLoaded value)? loaded,
    TResult Function(TouringDetailExported value)? exported,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TouringDetailLoaded() when loaded != null:
        return loaded(_that);
      case TouringDetailExported() when exported != null:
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
    required TResult Function(TouringDetailLoaded value) loaded,
    required TResult Function(TouringDetailExported value) exported,
  }) {
    final _that = this;
    switch (_that) {
      case TouringDetailLoaded():
        return loaded(_that);
      case TouringDetailExported():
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
    TResult? Function(TouringDetailLoaded value)? loaded,
    TResult? Function(TouringDetailExported value)? exported,
  }) {
    final _that = this;
    switch (_that) {
      case TouringDetailLoaded() when loaded != null:
        return loaded(_that);
      case TouringDetailExported() when exported != null:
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
    TResult Function(String tourId)? loaded,
    TResult Function(String tourId, TourExportFormat format)? exported,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TouringDetailLoaded() when loaded != null:
        return loaded(_that.tourId);
      case TouringDetailExported() when exported != null:
        return exported(_that.tourId, _that.format);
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
    required TResult Function(String tourId) loaded,
    required TResult Function(String tourId, TourExportFormat format) exported,
  }) {
    final _that = this;
    switch (_that) {
      case TouringDetailLoaded():
        return loaded(_that.tourId);
      case TouringDetailExported():
        return exported(_that.tourId, _that.format);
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
    TResult? Function(String tourId)? loaded,
    TResult? Function(String tourId, TourExportFormat format)? exported,
  }) {
    final _that = this;
    switch (_that) {
      case TouringDetailLoaded() when loaded != null:
        return loaded(_that.tourId);
      case TouringDetailExported() when exported != null:
        return exported(_that.tourId, _that.format);
      case _:
        return null;
    }
  }
}

/// @nodoc

class TouringDetailLoaded implements TouringDetailEvent {
  const TouringDetailLoaded(this.tourId);

  @override
  final String tourId;

  /// Create a copy of TouringDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TouringDetailLoadedCopyWith<TouringDetailLoaded> get copyWith =>
      _$TouringDetailLoadedCopyWithImpl<TouringDetailLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TouringDetailLoaded &&
            (identical(other.tourId, tourId) || other.tourId == tourId));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, tourId);
  }

  @override
  String toString() {
    return 'TouringDetailEvent.loaded(tourId: $tourId)';
  }
}

/// @nodoc
abstract mixin class $TouringDetailLoadedCopyWith<$Res>
    implements $TouringDetailEventCopyWith<$Res> {
  factory $TouringDetailLoadedCopyWith(
          TouringDetailLoaded value, $Res Function(TouringDetailLoaded) _then) =
      _$TouringDetailLoadedCopyWithImpl;
  @override
  @useResult
  $Res call({String tourId});
}

/// @nodoc
class _$TouringDetailLoadedCopyWithImpl<$Res>
    implements $TouringDetailLoadedCopyWith<$Res> {
  _$TouringDetailLoadedCopyWithImpl(this._self, this._then);

  final TouringDetailLoaded _self;
  final $Res Function(TouringDetailLoaded) _then;

  /// Create a copy of TouringDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? tourId = null,
  }) {
    return _then(TouringDetailLoaded(
      null == tourId
          ? _self.tourId
          : tourId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class TouringDetailExported implements TouringDetailEvent {
  const TouringDetailExported(this.tourId, this.format);

  @override
  final String tourId;
  final TourExportFormat format;

  /// Create a copy of TouringDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TouringDetailExportedCopyWith<TouringDetailExported> get copyWith =>
      _$TouringDetailExportedCopyWithImpl<TouringDetailExported>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TouringDetailExported &&
            (identical(other.tourId, tourId) || other.tourId == tourId) &&
            (identical(other.format, format) || other.format == format));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, tourId, format);
  }

  @override
  String toString() {
    return 'TouringDetailEvent.exported(tourId: $tourId, format: $format)';
  }
}

/// @nodoc
abstract mixin class $TouringDetailExportedCopyWith<$Res>
    implements $TouringDetailEventCopyWith<$Res> {
  factory $TouringDetailExportedCopyWith(TouringDetailExported value,
          $Res Function(TouringDetailExported) _then) =
      _$TouringDetailExportedCopyWithImpl;
  @override
  @useResult
  $Res call({String tourId, TourExportFormat format});
}

/// @nodoc
class _$TouringDetailExportedCopyWithImpl<$Res>
    implements $TouringDetailExportedCopyWith<$Res> {
  _$TouringDetailExportedCopyWithImpl(this._self, this._then);

  final TouringDetailExported _self;
  final $Res Function(TouringDetailExported) _then;

  /// Create a copy of TouringDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? tourId = null,
    Object? format = null,
  }) {
    return _then(TouringDetailExported(
      null == tourId
          ? _self.tourId
          : tourId // ignore: cast_nullable_to_non_nullable
              as String,
      null == format
          ? _self.format
          : format // ignore: cast_nullable_to_non_nullable
              as TourExportFormat,
    ));
  }
}

// dart format on
