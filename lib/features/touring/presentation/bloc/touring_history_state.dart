import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/tour_session.dart';
import '../../domain/entities/tour_stats.dart';

part 'touring_history_state.freezed.dart';

@freezed
abstract class TouringHistoryState with _$TouringHistoryState {
  const factory TouringHistoryState.initial() = _Initial;
  const factory TouringHistoryState.loading() = _Loading;
  const factory TouringHistoryState.loaded({
    required List<TourSession> sessions,
    @Default(<String, TourStats>{}) Map<String, TourStats> stats,
  }) = _Loaded;
  const factory TouringHistoryState.error(String message) = _Error;
}
