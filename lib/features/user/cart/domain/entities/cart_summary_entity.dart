import 'package:equatable/equatable.dart';
import 'cart_item_entity.dart';

class CartSummaryEntity extends Equatable {
  final List<CartItemEntity> items;
  final double subTotal;
  final double deliveryFee;
  final double total;

  const CartSummaryEntity({
    required this.items,
    required this.subTotal,
    required this.deliveryFee,
    required this.total,
  });

  @override
  List<Object?> get props => [items, subTotal, deliveryFee, total];
}