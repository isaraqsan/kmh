import 'package:freezed_annotation/freezed_annotation.dart';

part 'touring_history_event.freezed.dart';

@freezed
sealed class TouringHistoryEvent with _$TouringHistoryEvent {
  const factory TouringHistoryEvent.loaded() = TouringHistoryLoaded;
  const factory TouringHistoryEvent.deleted(String tourId) =
      TouringHistoryDeleted;
}
