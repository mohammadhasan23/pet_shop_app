import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../domain/entities/tracking_step_entity.dart';
import '../../domain/repositories/i_order_tracking_repository.dart';
import '../datasources/order_tracking_remote_data_source.dart';
import '../models/tracking_step_model.dart';

class OrderTrackingRepositoryImpl
    implements IOrderTrackingRepository {
  final IOrderTrackingRemoteDataSource remoteDataSource;

  OrderTrackingRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<Either<String, List<TrackingStepEntity>>>
  getOrderTrackingStatus(int orderId) async {
    try {
      final status =
      await remoteDataSource.getOrderStatus(orderId);

      final List<TrackingStepEntity> steps = [];

      steps.add(
        TrackingStepModel(
          title: "تم إنشاء الطلب",
          description: "تم استلام طلبك",
          status: StepStatus.completed,
          stepOrder: 0,
        ),
      );

      switch (status) {
        case "Pending":
          steps.add(
            const TrackingStepModel(
              title: "قيد التحضير",
              description: "",
              status: StepStatus.pending,
              stepOrder: 1,
            ),
          );

          steps.add(
            const TrackingStepModel(
              title: "قيد الشحن",
              description: "",
              status: StepStatus.pending,
              stepOrder: 2,
            ),
          );

          steps.add(
            const TrackingStepModel(
              title: "تم التسليم",
              description: "",
              status: StepStatus.pending,
              stepOrder: 3,
            ),
          );
          break;

        case "Preparing":
          steps.add(
            const TrackingStepModel(
              title: "قيد التحضير",
              description: "يجري تجهيز الطلب",
              status: StepStatus.active,
              stepOrder: 1,
            ),
          );

          steps.add(
            const TrackingStepModel(
              title: "قيد الشحن",
              description: "",
              status: StepStatus.pending,
              stepOrder: 2,
            ),
          );

          steps.add(
            const TrackingStepModel(
              title: "تم التسليم",
              description: "",
              status: StepStatus.pending,
              stepOrder: 3,
            ),
          );
          break;

        case "Shipping":
          steps.add(
            const TrackingStepModel(
              title: "قيد التحضير",
              description: "",
              status: StepStatus.completed,
              stepOrder: 1,
            ),
          );

          steps.add(
            const TrackingStepModel(
              title: "قيد الشحن",
              description: "الطلب في الطريق إليك",
              status: StepStatus.active,
              stepOrder: 2,
            ),
          );

          steps.add(
            const TrackingStepModel(
              title: "تم التسليم",
              description: "",
              status: StepStatus.pending,
              stepOrder: 3,
            ),
          );
          break;

        case "Delivered":
          steps.add(
            const TrackingStepModel(
              title: "قيد التحضير",
              description: "",
              status: StepStatus.completed,
              stepOrder: 1,
            ),
          );

          steps.add(
            const TrackingStepModel(
              title: "قيد الشحن",
              description: "",
              status: StepStatus.completed,
              stepOrder: 2,
            ),
          );

          steps.add(
            const TrackingStepModel(
              title: "تم التسليم",
              description: "تم تسليم الطلب",
              status: StepStatus.completed,
              stepOrder: 3,
            ),
          );
          break;

        case "Cancelled":
          steps.clear();

          steps.add(
            const TrackingStepModel(
              title: "تم إلغاء الطلب",
              description: "تم إلغاء هذا الطلب",
              status: StepStatus.cancelled,
              stepOrder: 0,
            ),
          );
          break;
      }

      return Right(steps);
    } on DioException catch (e) {
      return Left(
        e.response?.data['message'] ??
            "فشل في جلب حالة الطلب",
      );
    } catch (e) {
      return Left(e.toString());
    }
  }
}