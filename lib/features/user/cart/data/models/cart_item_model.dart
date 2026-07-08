import '../../domain/entities/cart_item_entity.dart';

class CartItemModel extends CartItemEntity {
  const CartItemModel({
    required super.cartItemId,
    required super.productId,
    required super.productName,
    required super.variantInfo,
    required super.price,
    required super.quantity,
    required super.imageUrl,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      cartItemId: json["cartItemId"] ?? 0,
      productId: json["productId"] ?? 0,
      productName: json["productName"] ?? "",
      variantInfo: json["variantInfo"] ?? "",
      price: (json["price"] ?? 0).toDouble(),
      quantity: json["quantity"] ?? 1,
      imageUrl: json["imageUrl"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "cartItemId": cartItemId,
      "productId": productId,
      "productName": productName,
      "variantInfo": variantInfo,
      "price": price,
      "quantity": quantity,
      "imageUrl": imageUrl,
    };
  }
}