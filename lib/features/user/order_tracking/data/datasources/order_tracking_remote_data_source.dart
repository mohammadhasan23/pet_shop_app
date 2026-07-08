import '../../../../../core/network/dio_client.dart';

abstract class IOrderTrackingRemoteDataSource {
  Future<String> getOrderStatus(int orderId);
}

class OrderTrackingRemoteDataSourceImpl
    implements IOrderTrackingRemoteDataSource {

  @override
  Future<String> getOrderStatus(int orderId) async {
    final response =
    await DioClient.dio.get('orders/$orderId');

    return response.data['data']['status'];
  }
}