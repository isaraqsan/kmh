import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/tour_session.dart';
import '../../domain/entities/tour_stats.dart';
import '../../domain/entities/track_point.dart';

part 'touring_detail_state.freezed.dart';

@freezed
abstract class TouringDetailState with _$TouringDetailState {
  const factory TouringDetailState.initial() = _Initial;
  const factory TouringDetailState.loading() = _Loading;
  const factory TouringDetailState.loaded({
    required TourSession session,
    required List<TrackPoint> points,
    required TourStats stats,
    String? exportedPath,
  }) = _Loaded;
  const factory TouringDetailState.error(String message) = _Error;
}
