import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/tour_stats.dart';
import '../../domain/usecases/delete_tour.dart';
import '../../domain/usecases/get_tour_history.dart';
import '../../domain/usecases/get_tour_stats.dart';
import 'touring_history_event.dart';
import 'touring_history_state.dart';

class TouringHistoryBloc
    extends Bloc<TouringHistoryEvent, TouringHistoryState> {
  TouringHistoryBloc({
    required GetTourHistory getTourHistory,
    required DeleteTour deleteTour,
    required GetTourStats getTourStats,
  })  : _getTourHistory = getTourHistory,
        _deleteTour = deleteTour,
        _getTourStats = getTourStats,
        super(const TouringHistoryState.initial()) {
    on<TouringHistoryLoaded>(_onLoaded);
    on<TouringHistoryDeleted>(_onDeleted);
  }

  final GetTourHistory _getTourHistory;
  final DeleteTour _deleteTour;
  final GetTourStats _getTourStats;

  Future<void> _onLoaded(
    TouringHistoryLoaded event,
    Emitter<TouringHistoryState> emit,
  ) async {
    emit(const TouringHistoryState.loading());
    try {
      final sessions = await _getTourHistory(const NoParams());
      final Map<String, TourStats> stats = {};
      for (final session in sessions) {
        try {
          stats[session.id] =
              await _getTourStats(GetTourStatsParams(session.id));
        } on Failure {
          continue;
        }
      }
      emit(
        TouringHistoryState.loaded(
          sessions: sessions,
          stats: stats,
        ),
      );
    } on Failure catch (failure) {
      emit(TouringHistoryState.error(failure.message));
    } catch (_) {
      emit(
        const TouringHistoryState.error('Gagal memuat riwayat touring'),
      );
    }
  }

  Future<void> _onDeleted(
    TouringHistoryDeleted event,
    Emitter<TouringHistoryState> emit,
  ) async {
    try {
      await _deleteTour(DeleteTourParams(event.tourId));
      add(const TouringHistoryLoaded());
    } on Failure catch (failure) {
      emit(TouringHistoryState.error(failure.message));
    } catch (_) {
      emit(
        const TouringHistoryState.error('Gagal menghapus touring'),
      );
    }
  }
}
