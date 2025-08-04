import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:funix/model/furniture_model.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartState(cartItems: [], totalPrice: 0));

  void addToCart(FurnitureProduct product) {
    final updatedCart = List<FurnitureProduct>.from(state.cartItems)
      ..add(product);
    final newTotal = _calculateTotal(updatedCart);
    emit(CartState(cartItems: updatedCart, totalPrice: newTotal));
  }

  void removeFromCart(FurnitureProduct product) {
    final updatedCart = List<FurnitureProduct>.from(state.cartItems)
      ..removeWhere((item) => item.id == product.id);
    final newTotal = _calculateTotal(updatedCart);
    emit(CartState(cartItems: updatedCart, totalPrice: newTotal));
  }

  void clearCart() {
    emit(CartState(cartItems: [], totalPrice: 0));
  }

  double _calculateTotal(List<FurnitureProduct> items) {
    return items.fold(0, (sum, item) => sum + item.price);
  }
}
