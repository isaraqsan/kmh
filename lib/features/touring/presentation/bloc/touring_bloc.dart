import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/usecases/export_tour.dart';
import '../../domain/usecases/finish_tour.dart';
import '../../domain/usecases/get_active_tour.dart';
import '../../domain/usecases/start_tour.dart';
import '../../domain/usecases/watch_tracking.dart';
import 'touring_event.dart';
import 'touring_state.dart';

class TouringBloc extends Bloc<TouringEvent, TouringState> {
  TouringBloc({
    required StartTour startTour,
    required FinishTour finishTour,
    required WatchTracking watchTracking,
    required GetActiveTour getActiveTour,
    required ExportTour exportTour,
  })  : _startTour = startTour,
        _finishTour = finishTour,
        _watchTracking = watchTracking,
        _getActiveTour = getActiveTour,
        _exportTour = exportTour,
        super(const TouringState()) {
    on<TouringStarted>(_onStarted);
    on<TouringResumed>(_onResumed);
    on<TouringFinished>(_onFinished);
    on<TrackingUpdated>(_onTrackingUpdated);
    on<TouringExported>(_onExported);
  }

  final StartTour _startTour;
  final FinishTour _finishTour;
  final WatchTracking _watchTracking;
  final GetActiveTour _getActiveTour;
  final ExportTour _exportTour;
  StreamSubscription<dynamic>? _trackingSubscription;

  Future<void> _ensurePermissions(Emitter<TouringState> emit) async {
    emit(
      const TouringState(status: TouringStatus.requestingPermission),
    );

    if (!await Geolocator.isLocationServiceEnabled()) {
      emit(
        const TouringState(
          status: TouringStatus.error,
          errorMessage: 'GPS mati. Aktifkan layanan lokasi untuk merekam touring.',
          canOpenSettings: true,
        ),
      );
      throw const CacheFailure(message: 'GPS mati');
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      emit(
        const TouringState(
          status: TouringStatus.error,
          errorMessage:
              'Izin lokasi ditolak. Izinkan lokasi untuk merekam rute dan kecepatan.',
          canOpenSettings: true,
        ),
      );
      throw const CacheFailure(message: 'Izin lokasi ditolak');
    }
  }

  Future<void> _onStarted(
    TouringStarted event,
    Emitter<TouringState> emit,
  ) async {
    try {
      await _ensurePermissions(emit);
      final session = await _startTour(const NoParams());
      await WakelockPlus.enable();
      await _listenTracking(session.id, emit);
      emit(
        TouringState(
          status: TouringStatus.tracking,
          session: session,
        ),
      );
    } on Failure catch (failure) {
      if (state.status != TouringStatus.error) {
        emit(
          TouringState(
            status: TouringStatus.error,
            errorMessage: failure.message,
            canOpenSettings: true,
          ),
        );
      }
    } catch (_) {
      emit(
        const TouringState(
          status: TouringStatus.error,
          errorMessage: 'Gagal memulai tracking touring.',
        ),
      );
    }
  }

  Future<void> _onResumed(
    TouringResumed event,
    Emitter<TouringState> emit,
  ) async {
    try {
      final session = await _getActiveTour(const NoParams());
      if (session == null) {
        emit(const TouringState(status: TouringStatus.idle));
        return;
      }

      await _ensurePermissions(emit);
      final restored = await _startTour(const NoParams());
      await WakelockPlus.enable();
      await _listenTracking(restored.id, emit);
      emit(
        TouringState(
          status: TouringStatus.tracking,
          session: restored,
        ),
      );
    } on Failure catch (failure) {
      if (state.status != TouringStatus.error) {
        emit(
          TouringState(
            status: TouringStatus.error,
            errorMessage: failure.message,
            canOpenSettings: true,
          ),
        );
      }
    } catch (_) {
      emit(
        const TouringState(
          status: TouringStatus.error,
          errorMessage: 'Gagal memulihkan sesi touring.',
        ),
      );
    }
  }

  Future<void> _listenTracking(
    String tourId,
    Emitter<TouringState> emit,
  ) async {
    await _trackingSubscription?.cancel();
    _trackingSubscription = _watchTracking(
      WatchTrackingParams(tourId),
    ).listen((update) {
      add(TrackingUpdated(update));
    });
  }

  Future<void> _onFinished(
    TouringFinished event,
    Emitter<TouringState> emit,
  ) async {
    final session = state.session;
    if (session == null) return;

    try {
      await _trackingSubscription?.cancel();
      _trackingSubscription = null;
      final finished = await _finishTour(FinishTourParams(session.id));
      await WakelockPlus.disable();
      emit(
        state.copyWith(
          status: TouringStatus.finished,
          session: finished,
        ),
      );
    } on Failure catch (failure) {
      emit(
        state.copyWith(
          status: TouringStatus.error,
          errorMessage: failure.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: TouringStatus.error,
          errorMessage: 'Gagal mengakhiri touring.',
        ),
      );
    }
  }

  void _onTrackingUpdated(
    TrackingUpdated event,
    Emitter<TouringState> emit,
  ) {
    emit(
      state.copyWith(
        status: TouringStatus.tracking,
        latestPoint: event.update.point,
        stats: event.update.stats,
        routePoints: [...state.routePoints, event.update.point],
        exportedPath: null,
      ),
    );
  }

  Future<void> _onExported(
    TouringExported event,
    Emitter<TouringState> emit,
  ) async {
    final session = state.session;
    if (session == null) return;

    try {
      final path = await _exportTour(
        ExportTourParams(
          tourId: session.id,
          format: event.format,
        ),
      );
      emit(state.copyWith(exportedPath: path));
    } on Failure catch (failure) {
      emit(
        state.copyWith(
          status: TouringStatus.finished,
          errorMessage: failure.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: TouringStatus.finished,
          errorMessage: 'Gagal mengekspor touring.',
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    await _trackingSubscription?.cancel();
    await WakelockPlus.disable();
    return super.close();
  }
}
