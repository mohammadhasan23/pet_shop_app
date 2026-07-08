import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../domain/entities/cart_summary_entity.dart';
import '../../domain/repositories/i_cart_repository.dart';
import '../datasources/cart_remote_data_source.dart';

class CartRepositoryImpl implements ICartRepository {

  final ICartRemoteDataSource remoteDataSource;

  CartRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<Either<String, CartSummaryEntity>> getCart() async {
    try {

      final cart = await remoteDataSource.getCart();

      return Right(cart);

    } on DioException catch (e) {

      return Left(
        e.response?.data["message"] ??
            "حدث خطأ",
      );

    } catch (_) {

      return const Left(
        "حدث خطأ غير متوقع",
      );
    }
  }

  @override
  Future<Either<String, String>> addToCart(
      int productId,
      int quantity,
      ) async {
    try {

      final result = await remoteDataSource.addToCart(
        productId,
        quantity,
      );

      return Right(result);

    } on DioException catch (e) {

      return Left(
        e.response?.data["message"] ??
            "حدث خطأ",
      );

    } catch (_) {

      return const Left(
        "حدث خطأ غير متوقع",
      );
    }
  }

  @override
  Future<Either<String, String>> updateQuantity(
      int productId,
      int quantity,
      ) async {
    try {

      final result = await remoteDataSource.updateQuantity(
        productId,
        quantity,
      );

      return Right(result);

    } on DioException catch (e) {

      return Left(
        e.response?.data["message"] ??
            "حدث خطأ",
      );

    } catch (_) {

      return const Left(
        "حدث خطأ غير متوقع",
      );
    }
  }

  @override
  Future<Either<String, String>> removeItem(
      int cartItemId,
      ) async {
    try {

      final result = await remoteDataSource.removeItem(
        cartItemId,
      );

      return Right(result);

    } on DioException catch (e) {

      return Left(
        e.response?.data["message"] ??
            "حدث خطأ",
      );

    } catch (_) {

      return const Left(
        "حدث خطأ غير متوقع",
      );
    }
  }

  @override
  Future<Either<String, int>> checkout() async {
    try {
      final orderId = await remoteDataSource.checkout();

      return Right(orderId);
    } on DioException catch (e) {
      return Left(
        e.response?.data["message"] ?? "حدث خطأ",
      );
    } catch (_) {
      return const Left("حدث خطأ غير متوقع");
    }
  }

}