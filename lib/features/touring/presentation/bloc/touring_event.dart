import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/tour_tracking_update.dart';
import '../../domain/repositories/touring_repository.dart';

part 'touring_event.freezed.dart';

@freezed
sealed class TouringEvent with _$TouringEvent {
  const factory TouringEvent.started() = TouringStarted;
  const factory TouringEvent.resumed() = TouringResumed;
  const factory TouringEvent.finished() = TouringFinished;
  const factory TouringEvent.trackingUpdated(
    TourTrackingUpdate update,
  ) = TrackingUpdated;
  const factory TouringEvent.exported(TourExportFormat format) =
      TouringExported;
}
