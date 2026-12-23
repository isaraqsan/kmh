import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/tour_session.dart';
import '../../domain/entities/tour_stats.dart';
import '../../domain/entities/track_point.dart';

part 'touring_state.freezed.dart';

enum TouringStatus {
  idle,
  requestingPermission,
  tracking,
  finished,
  error,
}

@freezed
abstract class TouringState with _$TouringState {
  const factory TouringState({
    @Default(TouringStatus.idle) TouringStatus status,
    TourSession? session,
    TrackPoint? latestPoint,
    @Default(
      TourStats(
        distanceKm: 0,
        duration: Duration.zero,
        movingDuration: Duration.zero,
        averageKmh: 0,
        maxKmh: 0,
      ),
    )
    TourStats stats,
    @Default(<TrackPoint>[]) List<TrackPoint> routePoints,
    String? errorMessage,
    @Default(false) bool canOpenSettings,
    String? exportedPath,
  }) = _TouringState;
}
