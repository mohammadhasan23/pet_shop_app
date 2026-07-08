import '../datasource/home_remote_datasource.dart';
import '../models/category_model.dart';

class HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepository(this.remoteDataSource);

  Future<List<CategoryModel>> getCategories() {
    return remoteDataSource.getCategories();
  }
}