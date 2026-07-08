import '../../domain/entities/tracking_step_entity.dart';

class TrackingStepModel extends TrackingStepEntity {
  const TrackingStepModel({
    required super.title,
    required super.description,
    required super.status,
    required super.stepOrder,
  });

  factory TrackingStepModel.fromJson(Map<String, dynamic> json) {
    return TrackingStepModel(
      title: json['title'],
      description: json['description'],
      status: _parseStatus(json['status']),
      stepOrder: json['stepOrder'],
    );
  }

  static StepStatus _parseStatus(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return StepStatus.completed;

      case 'active':
        return StepStatus.active;

      default:
        return StepStatus.pending;
    }
  }
}