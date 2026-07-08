import 'package:dio/dio.dart';
import '../models/sub_category_model.dart';
import '../models/product_model.dart';

class SubCategoryRemoteDataSource {
  final Dio dio;

  SubCategoryRemoteDataSource(this.dio);

  Future<List<SubCategoryModel>> getByCategory(int categoryId) async {
    final res = await dio.get('SubCategories/category/$categoryId');

    return (res.data as List)
        .map((e) => SubCategoryModel.fromJson(e))
        .toList();
  }

  Future<List<ProductModel>> getProductsBySubCategory(int subId) async {
    final res = await dio.get('Products/subcategory/$subId');

    return (res.data as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }
}