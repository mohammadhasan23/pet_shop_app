import 'package:dio/dio.dart';
import '../models/product_model.dart';

class ProductRemoteDataSource {
  final Dio dio;

  ProductRemoteDataSource(this.dio);

  Future<List<ProductModel>> getBySubCategory(int subCategoryId) async {
    final response =
    await dio.get('Products/subcategory/$subCategoryId');

    return (response.data as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }

  Future<List<ProductModel>> searchProducts(String keyword) async {
    final response = await dio.get(
      'Products/search',
      queryParameters: {
        'keyword': keyword,
      },
    );

    return (response.data as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }
}