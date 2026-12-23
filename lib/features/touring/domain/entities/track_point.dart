import 'package:equatable/equatable.dart';

class TrackPoint extends Equatable {
  final double lat;
  final double lng;
  final double speedKmh;
  final double accuracy;
  final double altitude;
  final double heading;
  final DateTime timestamp;

  const TrackPoint({
    required this.lat,
    required this.lng,
    required this.speedKmh,
    required this.accuracy,
    required this.altitude,
    required this.heading,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [
        lat,
        lng,
        speedKmh,
        accuracy,
        altitude,
        heading,
        timestamp,
      ];
}
