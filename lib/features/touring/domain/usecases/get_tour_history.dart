import '../../../../core/usecase/usecase.dart';
import '../entities/tour_session.dart';
import '../repositories/touring_repository.dart';

class GetTourHistory extends UseCase<List<TourSession>, NoParams> {
  final TouringRepository repository;

  GetTourHistory(this.repository);

  @override
  Future<List<TourSession>> call(NoParams params) =>
      repository.getTourHistory();
}
