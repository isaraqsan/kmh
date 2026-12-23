import '../../../../core/usecase/usecase.dart';
import '../repositories/touring_repository.dart';

class ExportTourParams {
  final String tourId;
  final TourExportFormat format;
  const ExportTourParams({
    required this.tourId,
    required this.format,
  });
}

class ExportTour extends UseCase<String, ExportTourParams> {
  final TouringRepository repository;

  ExportTour(this.repository);

  @override
  Future<String> call(ExportTourParams params) =>
      repository.exportTour(params.tourId, params.format);
}
