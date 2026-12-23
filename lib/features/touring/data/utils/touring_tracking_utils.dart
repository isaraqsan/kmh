import 'package:geolocator/geolocator.dart';

import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/tour_stats.dart';
import '../../domain/entities/track_point.dart';

class TouringTrackingUtils {
  static TrackPoint filterPosition(Position position) {
    final rawSpeedKmh = (position.speed * 3.6).clamp(0, double.infinity);
    final speedKmh = rawSpeedKmh < AppConstants.tourStoppedSpeedKmh
        ? 0.0
        : rawSpeedKmh.toDouble();

    return TrackPoint(
      lat: position.latitude,
      lng: position.longitude,
      speedKmh: speedKmh,
      accuracy: position.accuracy,
      altitude: position.altitude,
      heading: position.heading,
      timestamp: position.timestamp,
    );
  }

  static bool acceptsPoint(TrackPoint point) =>
      point.accuracy <= AppConstants.tourMaxAcceptedAccuracyMeters;

  static TourStats calculateStats(
    DateTime startedAt,
    DateTime? endedAt,
    List<TrackPoint> points,
  ) {
    double distanceMeters = 0;
    int movingMilliseconds = 0;
    double maxKmh = 0;

    TrackPoint? previous;
    for (final point in points) {
      if (point.speedKmh > maxKmh) maxKmh = point.speedKmh;

      if (previous != null) {
        if (point.speedKmh >= AppConstants.tourStoppedSpeedKmh) {
          distanceMeters += Geolocator.distanceBetween(
            previous.lat,
            previous.lng,
            point.lat,
            point.lng,
          );
          movingMilliseconds +=
              point.timestamp.difference(previous.timestamp).inMilliseconds;
        }
      }
      previous = point;
    }

    final end = endedAt ?? DateTime.now();
    final durationMilliseconds =
        end.difference(startedAt).inMilliseconds.clamp(0, double.infinity);
    final duration = Duration(
      milliseconds: durationMilliseconds.toInt(),
    );
    final distanceKm = distanceMeters / 1000;
    final durationHours = duration.inMilliseconds / 3600000;
    final averageKmh =
        durationHours > 0 ? distanceKm / durationHours : 0.0;

    return TourStats(
      distanceKm: distanceKm,
      duration: duration,
      movingDuration: Duration(milliseconds: movingMilliseconds),
      averageKmh: averageKmh,
      maxKmh: maxKmh,
    );
  }
}
