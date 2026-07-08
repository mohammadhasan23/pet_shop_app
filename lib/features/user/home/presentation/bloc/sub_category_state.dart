import '../../data/models/sub_category_model.dart';
import '../../data/models/product_model.dart';

abstract class SubCategoryState {}

class SubCategoryInitial extends SubCategoryState {}

class SubCategoryLoading extends SubCategoryState {}

class SubCategoryLoaded extends SubCategoryState {
  final List<SubCategoryModel> subCategories;
  final Map<int, List<ProductModel>> products;

  SubCategoryLoaded({
    required this.subCategories,
    required this.products,
  });
}

class SubCategoryError extends SubCategoryState {
  final String message;

  SubCategoryError(this.message);
}