import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/i_cart_repository.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final ICartRepository cartRepository;

  CartBloc(this.cartRepository) : super(CartInitial()) {
    // تحميل السلة
    on<LoadCartEvent>((event, emit) async {
      emit(CartLoading());

      final result = await cartRepository.getCart();

      result.fold(
        (failure) => emit(CartError(failure)),
        (cartSummary) => emit(CartLoaded(cartSummary)),
      );
    });

    // إضافة منتج
    on<AddItemEvent>((event, emit) async {
      emit(CartLoading());

      final result = await cartRepository.addToCart(
        event.productId,
        event.quantity,
      );

      await result.fold(
        (failure) async {
          emit(CartError(failure));
        },
        (_) async {
          final cartResult = await cartRepository.getCart();

          cartResult.fold(
            (failure) => emit(CartError(failure)),
            (cartSummary) => emit(CartLoaded(cartSummary)),
          );
        },
      );
    });

    // تحديث الكمية
    on<UpdateItemQuantityEvent>((event, emit) async {
      if (event.quantity < 1) return;

      emit(CartLoading());

      final result = await cartRepository.updateQuantity(
        event.productId,
        event.quantity,
      );

      await result.fold(
        (failure) async {
          emit(CartError(failure));
        },
        (_) async {
          final cartResult = await cartRepository.getCart();

          cartResult.fold(
            (failure) => emit(CartError(failure)),
            (cartSummary) => emit(CartLoaded(cartSummary)),
          );
        },
      );
    });

    // حذف عنصر
    on<RemoveItemEvent>((event, emit) async {
      emit(CartLoading());

      final result = await cartRepository.removeItem(
        event.cartItemId,
      );

      await result.fold(
        (failure) async {
          emit(CartError(failure));
        },
        (_) async {
          final cartResult = await cartRepository.getCart();

          cartResult.fold(
            (failure) => emit(CartError(failure)),
            (cartSummary) => emit(CartLoaded(cartSummary)),
          );
        },
      );
    });

    // إتمام الطلب
    on<CheckoutCartEvent>((event, emit) async {
      emit(CartLoading());

      final result = await cartRepository.checkout();

      result.fold(
        (failure) {
          emit(CartError(failure));
        },
        (orderId) {
          emit(CheckoutSuccess(orderId));
        },
      );
    });
  }
}
