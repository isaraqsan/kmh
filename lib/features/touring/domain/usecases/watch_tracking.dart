import '../entities/tour_tracking_update.dart';
import '../repositories/touring_repository.dart';

class WatchTrackingParams {
  final String tourId;
  const WatchTrackingParams(this.tourId);
}

class WatchTracking {
  final TouringRepository repository;

  WatchTracking(this.repository);

  Stream<TourTrackingUpdate> call(WatchTrackingParams params) =>
      repository.watchTracking(params.tourId);
}
