import 'package:equatable/equatable.dart';

enum TourStatus { active, finished }

class TourSession extends Equatable {
  final String id;
  final DateTime startedAt;
  final DateTime? endedAt;
  final TourStatus status;

  const TourSession({
    required this.id,
    required this.startedAt,
    this.endedAt,
    required this.status,
  });

  @override
  List<Object?> get props => [id, startedAt, endedAt, status];
}
