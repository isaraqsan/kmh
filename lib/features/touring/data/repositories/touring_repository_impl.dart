import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/tour_session.dart';
import '../../domain/entities/tour_stats.dart';
import '../../domain/entities/tour_tracking_update.dart';
import '../../domain/entities/track_point.dart';
import '../../domain/repositories/touring_repository.dart';
import '../datasources/touring_local_data_source.dart';
import '../services/touring_tracking_service.dart';
import '../utils/tour_export_generator.dart';

class TouringRepositoryImpl implements TouringRepository {
  final TouringLocalDataSource localDataSource;
  final TouringTrackingService trackingService;

  TouringRepositoryImpl({
    required this.localDataSource,
    required this.trackingService,
  });

  @override
  Future<TourSession> startTour() async {
    try {
      return await trackingService.startTour();
    } catch (_) {
      throw const UnknownFailure();
    }
  }

  @override
  Future<TourSession> finishTour(String tourId) async {
    try {
      return await trackingService.finishTour(tourId);
    } catch (_) {
      throw const UnknownFailure();
    }
  }

  @override
  Stream<TourTrackingUpdate> watchTracking(String tourId) =>
      trackingService.updates;

  @override
  Future<TourSession?> getActiveTour() async {
    try {
      return await trackingService.getActiveTour();
    } catch (_) {
      throw const CacheFailure(message: 'Gagal memulihkan tur aktif');
    }
  }

  @override
  Future<List<TourSession>> getTourHistory() async {
    try {
      final models = await localDataSource.getHistory();
      return models.map((model) => model.toEntity()).toList();
    } catch (_) {
      throw const CacheFailure(message: 'Gagal membaca riwayat tur');
    }
  }

  @override
  Future<({TourSession session, List<TrackPoint> points})> getTourDetail(
    String tourId,
  ) async {
    try {
      final model = await localDataSource.getSession(tourId);
      if (model == null) {
        throw const CacheFailure(message: 'Tur tidak ditemukan');
      }
      final points = await localDataSource.getPoints(tourId);
      return (session: model.toEntity(), points: points);
    } on CacheFailure {
      rethrow;
    } catch (_) {
      throw const CacheFailure(message: 'Gagal membaca detail tur');
    }
  }

  @override
  Future<void> deleteTour(String tourId) async {
    try {
      await localDataSource.deleteTour(tourId);
    } catch (_) {
      throw const CacheFailure(message: 'Gagal menghapus tur');
    }
  }

  @override
  Future<String> exportTour(
    String tourId,
    TourExportFormat format,
  ) async {
    try {
      final detail = await getTourDetail(tourId);
      final now = DateTime.now();
      final timestamp =
          '${now.year.toString().padLeft(4, '0')}'
          '${now.month.toString().padLeft(2, '0')}'
          '${now.day.toString().padLeft(2, '0')}'
          '_${now.hour.toString().padLeft(2, '0')}'
          '${now.minute.toString().padLeft(2, '0')}';
      final extension = format == TourExportFormat.gpx ? 'gpx' : 'csv';
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/touring_$timestamp.$extension');

      final content = format == TourExportFormat.gpx
          ? TourExportGenerator.gpx(detail.session, detail.points)
          : TourExportGenerator.csv(detail.points);
      await file.writeAsString(content);
      return file.path;
    } on CacheFailure {
      rethrow;
    } catch (_) {
      throw const CacheFailure(message: 'Gagal mengekspor tur');
    }
  }

  @override
  Future<TourStats> getTourStats(String tourId) async {
    try {
      final detail = await getTourDetail(tourId);
      return await trackingService.calculateStats(detail.session);
    } on CacheFailure {
      rethrow;
    } catch (_) {
      throw const CacheFailure(message: 'Gagal menghitung statistik tur');
    }
  }
}
