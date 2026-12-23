import 'package:equatable/equatable.dart';

import 'tour_stats.dart';
import 'track_point.dart';

class TourTrackingUpdate extends Equatable {
  final TrackPoint point;
  final TourStats stats;

  const TourTrackingUpdate({
    required this.point,
    required this.stats,
  });

  @override
  List<Object?> get props => [point, stats];
}
