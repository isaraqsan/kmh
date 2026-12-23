import '../../../../core/usecase/usecase.dart';
import '../entities/tour_session.dart';
import '../entities/track_point.dart';
import '../repositories/touring_repository.dart';

class GetTourDetailParams {
  final String tourId;
  const GetTourDetailParams(this.tourId);
}

class GetTourDetail
    extends UseCase<({TourSession session, List<TrackPoint> points}),
        GetTourDetailParams> {
  final TouringRepository repository;

  GetTourDetail(this.repository);

  @override
  Future<({TourSession session, List<TrackPoint> points})> call(
    GetTourDetailParams params,
  ) =>
      repository.getTourDetail(params.tourId);
}
