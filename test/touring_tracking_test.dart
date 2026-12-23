import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';

import 'package:base_flutter/features/touring/data/utils/tour_export_generator.dart';
import 'package:base_flutter/features/touring/data/utils/touring_tracking_utils.dart';
import 'package:base_flutter/features/touring/domain/entities/tour_session.dart';
import 'package:base_flutter/features/touring/domain/entities/track_point.dart';

void main() {
  final now = DateTime.utc(2026, 1, 2, 3, 4, 5);

  test('calculates distance, duration, and speed statistics', () {
    final points = [
      TrackPoint(
        lat: -6.200000,
        lng: 106.816666,
        speedKmh: 20,
        accuracy: 5,
        altitude: 10,
        heading: 90,
        timestamp: now,
      ),
      TrackPoint(
        lat: -6.201000,
        lng: 106.816666,
        speedKmh: 36,
        accuracy: 5,
        altitude: 11,
        heading: 180,
        timestamp: now.add(const Duration(minutes: 1)),
      ),
    ];

    final stats = TouringTrackingUtils.calculateStats(
      now,
      now.add(const Duration(minutes: 2)),
      points,
    );

    expect(stats.distanceKm, greaterThan(0));
    expect(stats.duration, const Duration(minutes: 2));
    expect(stats.movingDuration, const Duration(minutes: 1));
    expect(stats.maxKmh, 36);
  });

  test('filters inaccurate position and normalizes stopped speed', () {
    final position = Position(
      longitude: 106.816666,
      latitude: -6.200000,
      timestamp: now,
      accuracy: 40,
      altitude: 10,
      altitudeAccuracy: 1,
      heading: 0,
      headingAccuracy: 1,
      speed: 0.1,
      speedAccuracy: 1,
    );

    final point = TouringTrackingUtils.filterPosition(position);
    expect(point.accuracy, 40);
    expect(TouringTrackingUtils.acceptsPoint(point), isFalse);

    final stopped = Position(
      longitude: 106.816666,
      latitude: -6.200000,
      timestamp: now,
      accuracy: 5,
      altitude: 10,
      altitudeAccuracy: 1,
      heading: 0,
      headingAccuracy: 1,
      speed: 0.2,
      speedAccuracy: 1,
    );
    expect(TouringTrackingUtils.filterPosition(stopped).speedKmh, 0);
  });

  test('generates GPX 1.1 track points', () {
    final session = TourSession(
      id: 'tour-test',
      startedAt: now,
      status: TourStatus.finished,
      endedAt: now.add(const Duration(minutes: 1)),
    );
    final point = TrackPoint(
      lat: -6.200000,
      lng: 106.816666,
      speedKmh: 20,
      accuracy: 5,
      altitude: 10,
      heading: 90,
      timestamp: now,
    );

    final gpx = TourExportGenerator.gpx(session, [point]);

    expect(gpx, contains('version="1.1"'));
    expect(gpx, contains('<trkseg>'));
    expect(gpx, contains('<trkpt lat="-6.200000" lon="106.816666">'));
    expect(gpx, contains('<ele>10.0</ele>'));
    expect(gpx, contains('<time>${now.toIso8601String()}</time>'));
  });
}
