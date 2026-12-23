import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/track_point.dart';

part 'track_point_model.freezed.dart';
part 'track_point_model.g.dart';

@freezed
abstract class TrackPointModel with _$TrackPointModel {
  const TrackPointModel._();

  const factory TrackPointModel({
    required String tourId,
    required double lat,
    required double lng,
    required double speedKmh,
    required double accuracy,
    required double altitude,
    required double heading,
    required DateTime timestamp,
  }) = _TrackPointModel;

  factory TrackPointModel.fromJson(Map<String, dynamic> json) =>
      _$TrackPointModelFromJson(json);

  TrackPoint toEntity() => TrackPoint(
        lat: lat,
        lng: lng,
        speedKmh: speedKmh,
        accuracy: accuracy,
        altitude: altitude,
        heading: heading,
        timestamp: timestamp,
      );
}
