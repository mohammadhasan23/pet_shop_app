import 'package:equatable/equatable.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

class LoadCartEvent extends CartEvent {}

class AddItemEvent extends CartEvent {
  final int productId;
  final int quantity;

  const AddItemEvent({
    required this.productId,
    required this.quantity,
  });

  @override
  List<Object?> get props => [
    productId,
    quantity,
  ];
}

class UpdateItemQuantityEvent extends CartEvent {
  final int productId;
  final int quantity;

  const UpdateItemQuantityEvent({
    required this.productId,
    required this.quantity,
  });

  @override
  List<Object?> get props => [
    productId,
    quantity,
  ];
}

class RemoveItemEvent extends CartEvent {
  final int cartItemId;

  const RemoveItemEvent(this.cartItemId);

  @override
  List<Object?> get props => [
    cartItemId,
  ];
}
class CheckoutCartEvent extends CartEvent {
  const CheckoutCartEvent();
}