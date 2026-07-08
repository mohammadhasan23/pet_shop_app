import 'package:equatable/equatable.dart';
import '../../domain/entities/tracking_step_entity.dart';

abstract class OrderTrackingState extends Equatable {
  const OrderTrackingState();

  @override
  List<Object?> get props => [];
}

class OrderTrackingInitial extends OrderTrackingState {}

class OrderTrackingLoading extends OrderTrackingState {}

class OrderTrackingLoaded extends OrderTrackingState {
  final List<TrackingStepEntity> steps;
  const OrderTrackingLoaded(this.steps);

  @override
  List<Object?> get props => [steps];
}

class OrderTrackingError extends OrderTrackingState {
  final String message;
  const OrderTrackingError(this.message);

  @override
  List<Object?> get props => [message];
}