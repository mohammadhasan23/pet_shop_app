import '../../data/models/product_model.dart';

abstract class SearchProductState {}

class SearchProductInitial extends SearchProductState {}

class SearchProductLoading extends SearchProductState {}

class SearchProductLoaded extends SearchProductState {
  final List<ProductModel> products;

  SearchProductLoaded(this.products);
}

class SearchProductError extends SearchProductState {
  final String message;

  SearchProductError(this.message);
}