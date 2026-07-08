import '../../domain/entities/cart_summary_entity.dart';
import 'cart_item_model.dart';

class CartSummaryModel extends CartSummaryEntity {
  const CartSummaryModel({
    required super.items,
    required super.subTotal,
    required super.deliveryFee,
    required super.total,
  });

  factory CartSummaryModel.fromJson(Map<String, dynamic> json) {
    final items = (json["items"] as List<dynamic>? ?? [])
        .map((e) => CartItemModel.fromJson(e))
        .toList();

    return CartSummaryModel(
      items: items,
      subTotal: (json["subTotal"] ?? json["totalPrice"] ?? 0).toDouble(),
      deliveryFee: (json["deliveryFee"] ?? 0).toDouble(),
      total: (json["total"] ?? json["totalPrice"] ?? 0).toDouble(),
    );
  }
}