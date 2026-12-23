import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../domain/usecases/export_tour.dart';
import '../../domain/usecases/get_tour_detail.dart';
import '../../domain/usecases/get_tour_stats.dart';
import 'touring_detail_event.dart';
import 'touring_detail_state.dart';

class TouringDetailBloc
    extends Bloc<TouringDetailEvent, TouringDetailState> {
  TouringDetailBloc({
    required GetTourDetail getTourDetail,
    required GetTourStats getTourStats,
    required ExportTour exportTour,
  })  : _getTourDetail = getTourDetail,
        _getTourStats = getTourStats,
        _exportTour = exportTour,
        super(const TouringDetailState.initial()) {
    on<TouringDetailLoaded>(_onLoaded);
    on<TouringDetailExported>(_onExported);
  }

  final GetTourDetail _getTourDetail;
  final GetTourStats _getTourStats;
  final ExportTour _exportTour;

  Future<void> _onLoaded(
    TouringDetailLoaded event,
    Emitter<TouringDetailState> emit,
  ) async {
    emit(const TouringDetailState.loading());
    try {
      final detail =
          await _getTourDetail(GetTourDetailParams(event.tourId));
      final stats =
          await _getTourStats(GetTourStatsParams(event.tourId));
      emit(
        TouringDetailState.loaded(
          session: detail.session,
          points: detail.points,
          stats: stats,
        ),
      );
    } on Failure catch (failure) {
      emit(TouringDetailState.error(failure.message));
    } catch (_) {
      emit(
        const TouringDetailState.error('Gagal memuat detail touring'),
      );
    }
  }

  Future<void> _onExported(
    TouringDetailExported event,
    Emitter<TouringDetailState> emit,
  ) async {
    final current = state.mapOrNull(
      loaded: (value) => value,
    );
    if (current == null) return;

    try {
      final path = await _exportTour(
        ExportTourParams(
          tourId: event.tourId,
          format: event.format,
        ),
      );
      emit(current.copyWith(exportedPath: path));
    } on Failure catch (failure) {
      emit(TouringDetailState.error(failure.message));
    } catch (_) {
      emit(
        const TouringDetailState.error('Gagal mengekspor touring'),
      );
    }
  }
}
