import 'package:equatable/equatable.dart';

abstract class OrderTrackingEvent extends Equatable {
  const OrderTrackingEvent();

  @override
  List<Object?> get props => [];
}

class GetTrackingDetailsEvent extends OrderTrackingEvent {
  final int orderId;
  const GetTrackingDetailsEvent(this.orderId);

  @override
  List<Object?> get props => [orderId];
}