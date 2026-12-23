import '../../../../core/usecase/usecase.dart';
import '../entities/tour_session.dart';
import '../repositories/touring_repository.dart';

class StartTour extends UseCase<TourSession, NoParams> {
  final TouringRepository repository;

  StartTour(this.repository);

  @override
  Future<TourSession> call(NoParams params) => repository.startTour();
}
