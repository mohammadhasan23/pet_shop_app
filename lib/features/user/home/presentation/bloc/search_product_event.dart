abstract class SearchProductEvent {}

class SearchProductsEvent extends SearchProductEvent {
  final String keyword;

  SearchProductsEvent(this.keyword);
}

class ClearSearchEvent extends SearchProductEvent {}