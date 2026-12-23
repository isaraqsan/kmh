import '../../../../core/usecase/usecase.dart';
import '../repositories/touring_repository.dart';

class DeleteTourParams {
  final String tourId;
  const DeleteTourParams(this.tourId);
}

class DeleteTour extends UseCase<void, DeleteTourParams> {
  final TouringRepository repository;

  DeleteTour(this.repository);

  @override
  Future<void> call(DeleteTourParams params) =>
      repository.deleteTour(params.tourId);
}
