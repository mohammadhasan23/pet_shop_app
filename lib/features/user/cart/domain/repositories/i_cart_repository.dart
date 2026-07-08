import 'package:dartz/dartz.dart';

import '../entities/cart_summary_entity.dart';

abstract class ICartRepository {
  Future<Either<String, CartSummaryEntity>> getCart();

  Future<Either<String, String>> addToCart(
      int productId,
      int quantity,
      );

  Future<Either<String, String>> updateQuantity(
      int productId,
      int quantity,
      );

  Future<Either<String, String>> removeItem(
      int cartItemId,
      );

  Future<Either<String, int>> checkout();
}