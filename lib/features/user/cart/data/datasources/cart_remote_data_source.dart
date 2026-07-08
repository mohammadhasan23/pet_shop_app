import 'package:dio/dio.dart';
import '../models/cart_summary_model.dart';

abstract class ICartRemoteDataSource {
  Future<CartSummaryModel> getCart();
  Future<String> addToCart(int productId, int quantity);
  Future<String> updateQuantity(int productId, int quantity);
  Future<String> removeItem(int cartItemId);
  Future<int> checkout();
}

class CartRemoteDataSourceImpl implements ICartRemoteDataSource {
  final Dio dio;

  final String baseUrl = 'http://192.168.1.140:5230/api/Cart';

  CartRemoteDataSourceImpl(this.dio);

  @override
  Future<CartSummaryModel> getCart() async {
    final response = await dio.get(baseUrl);

    return CartSummaryModel.fromJson(
      response.data["data"],
    );
  }

  @override
  Future<String> addToCart(int productId, int quantity) async {
    final response = await dio.post(
      "$baseUrl/add",
      data: {
        "productId": productId,
        "quantity": quantity,
      },
    );

    return response.data["message"];
  }

  @override
  Future<String> updateQuantity(int productId, int quantity) async {
    final response = await dio.put(
      "$baseUrl/update-quantity",
      data: {
        "productId": productId,
        "quantity": quantity,
      },
    );

    return response.data["message"];
  }

  @override
  Future<String> removeItem(int cartItemId) async {
    final response = await dio.delete(
      "$baseUrl/$cartItemId",
    );

    return response.data["message"];
  }

  @override
  Future<int> checkout() async {
    final response = await dio.post(
      "http://192.168.1.140:5230/api/Orders",
    );

    return response.data["data"]["orderId"];
  }
}