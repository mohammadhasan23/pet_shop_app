import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/home_repository.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository repository;

  HomeBloc(this.repository) : super(HomeInitial()) {
    on<LoadCategoriesEvent>(_loadCategories);
  }

  Future<void> _loadCategories(
      LoadCategoriesEvent event,
      Emitter<HomeState> emit,
      ) async {
    emit(HomeLoading());

    try {
      final categories = await repository.getCategories();

      emit(HomeLoaded(categories));
    } catch (e) {
      emit(
        HomeError(
          e.toString().replaceFirst('Exception: ', ''),
        ),
      );
    }
  }
}