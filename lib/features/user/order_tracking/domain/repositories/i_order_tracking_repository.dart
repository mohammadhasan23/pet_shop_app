import 'package:dartz/dartz.dart';

import '../entities/tracking_step_entity.dart';

abstract class IOrderTrackingRepository {
  Future<Either<String, List<TrackingStepEntity>>> getOrderTrackingStatus(
      int orderId);
}