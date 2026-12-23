import '../../../../core/usecase/usecase.dart';
import '../entities/tour_stats.dart';
import '../repositories/touring_repository.dart';

class GetTourStatsParams {
  final String tourId;
  const GetTourStatsParams(this.tourId);
}

class GetTourStats extends UseCase<TourStats, GetTourStatsParams> {
  final TouringRepository repository;

  GetTourStats(this.repository);

  @override
  Future<TourStats> call(GetTourStatsParams params) =>
      repository.getTourStats(params.tourId);
}
