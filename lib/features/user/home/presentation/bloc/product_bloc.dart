import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/product_repository.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository repository;

  ProductBloc(this.repository) : super(ProductInitial()) {
    on<LoadProductsEvent>(_loadProducts);
  }

  Future<void> _loadProducts(
      LoadProductsEvent event,
      Emitter<ProductState> emit,
      ) async {
    emit(ProductLoading());

    try {
      final products = await repository.getBySubCategory(
        event.subCategoryId,
      );

      emit(ProductLoaded(products));
    } catch (e) {
      emit(
        ProductError(
          e.toString().replaceFirst('Exception: ', ''),
        ),
      );
    }
  }
}