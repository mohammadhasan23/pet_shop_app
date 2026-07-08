abstract class SubCategoryEvent {}

class LoadSubCategoriesEvent extends SubCategoryEvent {
  final int categoryId;

  LoadSubCategoriesEvent(this.categoryId);
}