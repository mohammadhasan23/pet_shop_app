import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/sub_category_repository.dart';
import '../../data/models/product_model.dart';

import 'sub_category_event.dart';
import 'sub_category_state.dart';

class SubCategoryBloc extends Bloc<SubCategoryEvent, SubCategoryState> {
  final SubCategoryRepository repository;

  SubCategoryBloc(this.repository) : super(SubCategoryInitial()) {
    on<LoadSubCategoriesEvent>(_load);
  }

  Future<void> _load(
      LoadSubCategoriesEvent event,
      Emitter<SubCategoryState> emit,
      ) async {
    emit(SubCategoryLoading());

    try {
      final subCategories =
      await repository.getByCategory(event.categoryId);

      final Map<int, List<ProductModel>> productsMap = {};

      for (final sub in subCategories) {
        final products = await repository.getProductsBySubCategory(sub.id);
        productsMap[sub.id] = products;
      }

      emit(SubCategoryLoaded(
        subCategories: subCategories,
        products: productsMap,
      ));
    } catch (e) {
      emit(SubCategoryError(e.toString()));
    }
  }
}