import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/tour_session.dart';

part 'tour_session_model.freezed.dart';
part 'tour_session_model.g.dart';

@freezed
abstract class TourSessionModel with _$TourSessionModel {
  const TourSessionModel._();

  const factory TourSessionModel({
    required String id,
    required DateTime startedAt,
    DateTime? endedAt,
    required String status,
  }) = _TourSessionModel;

  factory TourSessionModel.fromJson(Map<String, dynamic> json) =>
      _$TourSessionModelFromJson(json);

  factory TourSessionModel.fromEntity(TourSession session) =>
      TourSessionModel(
        id: session.id,
        startedAt: session.startedAt,
        endedAt: session.endedAt,
        status: session.status.name,
      );

  TourSession toEntity() => TourSession(
        id: id,
        startedAt: startedAt,
        endedAt: endedAt,
        status: TourStatus.values.byName(status),
      );
}
