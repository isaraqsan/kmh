import 'package:equatable/equatable.dart';

class TourStats extends Equatable {
  final double distanceKm;
  final Duration duration;
  final Duration movingDuration;
  final double averageKmh;
  final double maxKmh;

  const TourStats({
    required this.distanceKm,
    required this.duration,
    required this.movingDuration,
    required this.averageKmh,
    required this.maxKmh,
  });

  @override
  List<Object?> get props => [
        distanceKm,
        duration,
        movingDuration,
        averageKmh,
        maxKmh,
      ];
}
