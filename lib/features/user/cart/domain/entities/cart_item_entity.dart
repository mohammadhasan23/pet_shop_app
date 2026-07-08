import 'package:equatable/equatable.dart';

class CartItemEntity extends Equatable {
  final int cartItemId;
  final int productId;

  final String productName;
  final String variantInfo;
  final double price;
  final int quantity;
  final String imageUrl;

  const CartItemEntity({
    required this.cartItemId,
    required this.productId,
    required this.productName,
    required this.variantInfo,
    required this.price,
    required this.quantity,
    required this.imageUrl,
  });

  @override
  List<Object?> get props => [
    cartItemId,
    productId,
    productName,
    variantInfo,
    price,
    quantity,
    imageUrl,
  ];
}