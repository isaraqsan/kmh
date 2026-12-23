// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track_point_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TrackPointModel _$TrackPointModelFromJson(Map<String, dynamic> json) =>
    _TrackPointModel(
      tourId: json['tourId'] as String,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      speedKmh: (json['speedKmh'] as num).toDouble(),
      accuracy: (json['accuracy'] as num).toDouble(),
      altitude: (json['altitude'] as num).toDouble(),
      heading: (json['heading'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$TrackPointModelToJson(_TrackPointModel instance) =>
    <String, dynamic>{
      'tourId': instance.tourId,
      'lat': instance.lat,
      'lng': instance.lng,
      'speedKmh': instance.speedKmh,
      'accuracy': instance.accuracy,
      'altitude': instance.altitude,
      'heading': instance.heading,
      'timestamp': instance.timestamp.toIso8601String(),
    };
