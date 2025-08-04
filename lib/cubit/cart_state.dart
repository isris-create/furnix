part of 'cart_cubit.dart';

@immutable
class CartState {
  final List<FurnitureProduct> cartItems;
  final double totalPrice;

  const CartState({required this.cartItems, required this.totalPrice});
}
