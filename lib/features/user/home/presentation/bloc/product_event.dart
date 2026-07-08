abstract class ProductEvent {}

class LoadProductsEvent extends ProductEvent {
  final int subCategoryId;

  LoadProductsEvent(this.subCategoryId);
}