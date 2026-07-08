import '../datasource/product_remote_datasource.dart';
import '../models/product_model.dart';

class ProductRepository {
  final ProductRemoteDataSource remote;

  ProductRepository(this.remote);

  Future<List<ProductModel>> getBySubCategory(int subCategoryId) {
    return remote.getBySubCategory(subCategoryId);
  }

  Future<List<ProductModel>> searchProducts(String keyword) {
    return remote.searchProducts(keyword);
  }
}