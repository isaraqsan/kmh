import '../../../../core/usecase/usecase.dart';
import '../entities/tour_session.dart';
import '../repositories/touring_repository.dart';

class FinishTourParams {
  final String tourId;
  const FinishTourParams(this.tourId);
}

class FinishTour extends UseCase<TourSession, FinishTourParams> {
  final TouringRepository repository;

  FinishTour(this.repository);

  @override
  Future<TourSession> call(FinishTourParams params) =>
      repository.finishTour(params.tourId);
}
