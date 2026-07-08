import 'package:equatable/equatable.dart';

enum StepStatus {
  completed,
  active,
  pending,
  cancelled,
}

class TrackingStepEntity extends Equatable {
  final String title;
  final String description;
  final StepStatus status;
  final int stepOrder;

  const TrackingStepEntity({
    required this.title,
    required this.description,
    required this.status,
    required this.stepOrder,
  });

  @override
  List<Object?> get props => [
    title,
    description,
    status,
    stepOrder,
  ];
}