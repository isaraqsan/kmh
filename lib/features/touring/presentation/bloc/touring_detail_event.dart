import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/repositories/touring_repository.dart';

part 'touring_detail_event.freezed.dart';

@freezed
sealed class TouringDetailEvent with _$TouringDetailEvent {
  const factory TouringDetailEvent.loaded(String tourId) =
      TouringDetailLoaded;
  const factory TouringDetailEvent.exported(
    String tourId,
    TourExportFormat format,
  ) = TouringDetailExported;
}
