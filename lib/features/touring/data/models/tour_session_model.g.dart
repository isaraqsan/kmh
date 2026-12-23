// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tour_session_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TourSessionModel _$TourSessionModelFromJson(Map<String, dynamic> json) =>
    _TourSessionModel(
      id: json['id'] as String,
      startedAt: DateTime.parse(json['startedAt'] as String),
      endedAt: json['endedAt'] == null
          ? null
          : DateTime.parse(json['endedAt'] as String),
      status: json['status'] as String,
    );

Map<String, dynamic> _$TourSessionModelToJson(_TourSessionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'startedAt': instance.startedAt.toIso8601String(),
      'endedAt': instance.endedAt?.toIso8601String(),
      'status': instance.status,
    };
