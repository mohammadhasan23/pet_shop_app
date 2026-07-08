import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/i_order_tracking_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/i_order_tracking_repository.dart';
import 'order_tracking_event.dart';
import 'order_tracking_state.dart';

class OrderTrackingBloc extends Bloc<OrderTrackingEvent, OrderTrackingState> {
  final IOrderTrackingRepository trackingRepository;

  OrderTrackingBloc(this.trackingRepository) : super(OrderTrackingInitial()) {
    on<GetTrackingDetailsEvent>((event, emit) async {
      emit(OrderTrackingLoading());
      final result = await trackingRepository.getOrderTrackingStatus(event.orderId);
      result.fold(
            (failure) => emit(OrderTrackingError(failure)),
            (steps) {
          steps.sort((a, b) => a.stepOrder.compareTo(b.stepOrder));
          emit(OrderTrackingLoaded(steps));
        },
      );
    });
  }
}