import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/di/injection.dart';
import '../bloc/order_tracking_bloc.dart';
import '../bloc/order_tracking_event.dart';
import '../bloc/order_tracking_state.dart';
import '../widgets/tracking_step_widget.dar.dart';


class OrderTrackingPage extends StatelessWidget {
  final int orderId;

  const OrderTrackingPage({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OrderTrackingBloc>(
      create: (context) => Injection.orderTrackingBloc..add(GetTrackingDetailsEvent(orderId)),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            'تتبع الطلب #${orderId}',
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          iconTheme: const IconThemeData(color: Colors.black87),
        ),
        body: BlocBuilder<OrderTrackingBloc, OrderTrackingState>(
          builder: (context, state) {
            if (state is OrderTrackingLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is OrderTrackingError) {
              return Center(
                child: Text(state.message),
              );
            }

            if (state is OrderTrackingLoaded) {
              return ListView.builder(
                padding: EdgeInsets.all(20.r),
                itemCount: state.steps.length,
                itemBuilder: (context, index) {
                  return TrackingStepWidget(
                    step: state.steps[index],
                    isLast: index == state.steps.length - 1,
                  );
                },
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}