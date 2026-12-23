import '../entities/tour_session.dart';
import '../entities/tour_stats.dart';
import '../entities/tour_tracking_update.dart';
import '../entities/track_point.dart';

enum TourExportFormat { gpx, csv }

abstract class TouringRepository {
  Future<TourSession> startTour();
  Future<TourSession> finishTour(String tourId);
  Stream<TourTrackingUpdate> watchTracking(String tourId);
  Future<TourSession?> getActiveTour();
  Future<List<TourSession>> getTourHistory();
  Future<({TourSession session, List<TrackPoint> points})> getTourDetail(
    String tourId,
  );
  Future<void> deleteTour(String tourId);
  Future<String> exportTour(String tourId, TourExportFormat format);
  Future<TourStats> getTourStats(String tourId);
}
