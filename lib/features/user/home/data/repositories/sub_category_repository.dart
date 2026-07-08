import '../datasource/sub_category_remote_datasource.dart';
import '../models/sub_category_model.dart';
import '../models/product_model.dart';

class SubCategoryRepository {
  final SubCategoryRemoteDataSource remote;

  SubCategoryRepository(this.remote);

  Future<List<SubCategoryModel>> getByCategory(int id) {
    return remote.getByCategory(id);
  }

  Future<List<ProductModel>> getProductsBySubCategory(int subId) {
    return remote.getProductsBySubCategory(subId);
  }
}