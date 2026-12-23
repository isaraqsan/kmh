import '../../../../core/usecase/usecase.dart';
import '../entities/tour_session.dart';
import '../repositories/touring_repository.dart';

class GetActiveTour extends UseCase<TourSession?, NoParams> {
  final TouringRepository repository;

  GetActiveTour(this.repository);

  @override
  Future<TourSession?> call(NoParams params) => repository.getActiveTour();
}
