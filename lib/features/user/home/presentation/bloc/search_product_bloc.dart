import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/product_repository.dart';
import 'search_product_event.dart';
import 'search_product_state.dart';

class SearchProductBloc
    extends Bloc<SearchProductEvent, SearchProductState> {
  final ProductRepository repository;

  SearchProductBloc(this.repository)
      : super(SearchProductInitial()) {
    on<SearchProductsEvent>(_searchProducts);
    on<ClearSearchEvent>(_clearSearch);
  }

  Future<void> _searchProducts(
      SearchProductsEvent event,
      Emitter<SearchProductState> emit,
      ) async {
    if (event.keyword.trim().isEmpty) {
      emit(SearchProductInitial());
      return;
    }

    emit(SearchProductLoading());

    try {
      final products =
      await repository.searchProducts(event.keyword);

      emit(SearchProductLoaded(products));
    } catch (e) {
      emit(
        SearchProductError(
          e.toString().replaceFirst("Exception: ", ""),
        ),
      );
    }
  }

  void _clearSearch(
      ClearSearchEvent event,
      Emitter<SearchProductState> emit,
      ) {
    emit(SearchProductInitial());
  }
}