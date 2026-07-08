import 'package:equatable/equatable.dart';
import '../../domain/entities/cart_summary_entity.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final CartSummaryEntity cartSummary;
  const CartLoaded(this.cartSummary);

  @override
  List<Object?> get props => [cartSummary];
}

class CartError extends CartState {
  final String message;
  const CartError(this.message);

  @override
  List<Object?> get props => [message];
}

class CheckoutSuccess extends CartState {
  final int orderId;

  const CheckoutSuccess(this.orderId);

  @override
  List<Object?> get props => [orderId];
}