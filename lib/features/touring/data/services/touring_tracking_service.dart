import 'dart:async';

import 'package:geolocator/geolocator.dart';

import '../../domain/entities/tour_session.dart';
import '../../domain/entities/tour_stats.dart';
import '../../domain/entities/tour_tracking_update.dart';
import '../../domain/entities/track_point.dart';
import '../datasources/touring_local_data_source.dart';
import '../datasources/touring_location_data_source.dart';
import '../utils/touring_tracking_utils.dart';

class TouringTrackingService {
  final TouringLocalDataSource localDataSource;
  final TouringLocationDataSource locationDataSource;

  TourSession? _activeSession;
  final List<TrackPoint> _points = [];
  StreamSubscription<TrackPoint>? _positionSubscription;
  final StreamController<TourTrackingUpdate> _updates =
      StreamController<TourTrackingUpdate>.broadcast();

  TouringTrackingService({
    required this.localDataSource,
    required this.locationDataSource,
  });

  Stream<TourTrackingUpdate> get updates => _updates.stream;

  Future<TourSession> startTour() async {
    if (_activeSession != null) return _activeSession!;

    final restored = await localDataSource.getActiveSession();
    if (restored != null) {
      return restoreAndStart(restored.toEntity());
    }

    final now = DateTime.now();
    final session = TourSession(
      id: 'tour_${now.microsecondsSinceEpoch}',
      startedAt: now,
      status: TourStatus.active,
    );
    await localDataSource.insertSession(session);
    await _startTracking(session);
    return session;
  }

  Future<TourSession> restoreAndStart(TourSession session) async {
    _activeSession = session;
    _points
      ..clear()
      ..addAll(await localDataSource.getPoints(session.id));
    await _startTracking(session);
    return session;
  }

  Future<void> _startTracking(TourSession session) async {
    await _positionSubscription?.cancel();
    _activeSession = session;

    final enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) {
      throw Exception('Layanan lokasi tidak aktif');
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw Exception('Izin lokasi ditolak');
    }

    _positionSubscription =
        locationDataSource.watchPositions().listen((point) async {
      await localDataSource.insertPoint(session.id, point);
      _points.add(point);
      final stats = TouringTrackingUtils.calculateStats(
        session.startedAt,
        null,
        _points,
      );
      _updates.add(
        TourTrackingUpdate(point: point, stats: stats),
      );
    });
  }

  Future<TourSession> finishTour(String tourId) async {
    await _positionSubscription?.cancel();
    _positionSubscription = null;

    final endedAt = DateTime.now();
    await localDataSource.finishSession(tourId, endedAt);
    final model = await localDataSource.getSession(tourId);
    _activeSession = null;
    _points.clear();
    return model?.toEntity() ??
        TourSession(
          id: tourId,
          startedAt: endedAt,
          endedAt: endedAt,
          status: TourStatus.finished,
        );
  }

  Future<TourSession?> getActiveTour() async {
    if (_activeSession != null) return _activeSession;
    final model = await localDataSource.getActiveSession();
    if (model != null) _activeSession = model.toEntity();
    return _activeSession;
  }

  Future<TourStats> calculateStats(TourSession session) async {
    final points = await localDataSource.getPoints(session.id);
    return TouringTrackingUtils.calculateStats(
      session.startedAt,
      session.endedAt,
      points,
    );
  }

  void dispose() {
    _positionSubscription?.cancel();
    _updates.close();
  }
}
