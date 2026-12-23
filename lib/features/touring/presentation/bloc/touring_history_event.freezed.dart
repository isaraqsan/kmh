// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'touring_history_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TouringHistoryEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TouringHistoryEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TouringHistoryEvent()';
  }
}

/// @nodoc
class $TouringHistoryEventCopyWith<$Res> {
  $TouringHistoryEventCopyWith(
      TouringHistoryEvent _, $Res Function(TouringHistoryEvent) __);
}

/// Adds pattern-matching-related methods to [TouringHistoryEvent].
extension TouringHistoryEventPatterns on TouringHistoryEvent {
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
    TResult Function(TouringHistoryLoaded value)? loaded,
    TResult Function(TouringHistoryDeleted value)? deleted,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TouringHistoryLoaded() when loaded != null:
        return loaded(_that);
      case TouringHistoryDeleted() when deleted != null:
        return deleted(_that);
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
    required TResult Function(TouringHistoryLoaded value) loaded,
    required TResult Function(TouringHistoryDeleted value) deleted,
  }) {
    final _that = this;
    switch (_that) {
      case TouringHistoryLoaded():
        return loaded(_that);
      case TouringHistoryDeleted():
        return deleted(_that);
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
    TResult? Function(TouringHistoryLoaded value)? loaded,
    TResult? Function(TouringHistoryDeleted value)? deleted,
  }) {
    final _that = this;
    switch (_that) {
      case TouringHistoryLoaded() when loaded != null:
        return loaded(_that);
      case TouringHistoryDeleted() when deleted != null:
        return deleted(_that);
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
    TResult Function()? loaded,
    TResult Function(String tourId)? deleted,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TouringHistoryLoaded() when loaded != null:
        return loaded();
      case TouringHistoryDeleted() when deleted != null:
        return deleted(_that.tourId);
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
    required TResult Function() loaded,
    required TResult Function(String tourId) deleted,
  }) {
    final _that = this;
    switch (_that) {
      case TouringHistoryLoaded():
        return loaded();
      case TouringHistoryDeleted():
        return deleted(_that.tourId);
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
    TResult? Function()? loaded,
    TResult? Function(String tourId)? deleted,
  }) {
    final _that = this;
    switch (_that) {
      case TouringHistoryLoaded() when loaded != null:
        return loaded();
      case TouringHistoryDeleted() when deleted != null:
        return deleted(_that.tourId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class TouringHistoryLoaded implements TouringHistoryEvent {
  const TouringHistoryLoaded();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TouringHistoryLoaded);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TouringHistoryEvent.loaded()';
  }
}

/// @nodoc

class TouringHistoryDeleted implements TouringHistoryEvent {
  const TouringHistoryDeleted(this.tourId);

  final String tourId;

  /// Create a copy of TouringHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TouringHistoryDeletedCopyWith<TouringHistoryDeleted> get copyWith =>
      _$TouringHistoryDeletedCopyWithImpl<TouringHistoryDeleted>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TouringHistoryDeleted &&
            (identical(other.tourId, tourId) || other.tourId == tourId));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, tourId);
  }

  @override
  String toString() {
    return 'TouringHistoryEvent.deleted(tourId: $tourId)';
  }
}

/// @nodoc
abstract mixin class $TouringHistoryDeletedCopyWith<$Res>
    implements $TouringHistoryEventCopyWith<$Res> {
  factory $TouringHistoryDeletedCopyWith(TouringHistoryDeleted value,
          $Res Function(TouringHistoryDeleted) _then) =
      _$TouringHistoryDeletedCopyWithImpl;
  @useResult
  $Res call({String tourId});
}

/// @nodoc
class _$TouringHistoryDeletedCopyWithImpl<$Res>
    implements $TouringHistoryDeletedCopyWith<$Res> {
  _$TouringHistoryDeletedCopyWithImpl(this._self, this._then);

  final TouringHistoryDeleted _self;
  final $Res Function(TouringHistoryDeleted) _then;

  /// Create a copy of TouringHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? tourId = null,
  }) {
    return _then(TouringHistoryDeleted(
      null == tourId
          ? _self.tourId
          : tourId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
