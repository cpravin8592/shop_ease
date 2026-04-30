import '../../../../data/model/cart.dart';

abstract class CartState {}

class CartInitialState extends CartState {}

class CartLoadingState extends CartState {}

class CartSuccessState extends CartState {
  final List<CartItem> carts;

  CartSuccessState({required this.carts});
}

class CartAddSuccessState extends CartState {
  final String message;

  CartAddSuccessState({required this.message});
}

class CartErrorState extends CartState {
  final String errorMessage;

  CartErrorState({required this.errorMessage});
}

class CartDecrementQtySuccessState extends CartState {
  final String message;

  CartDecrementQtySuccessState({required this.message});
}

class DeleteCartSuccessState extends CartState {
  final String message;

  DeleteCartSuccessState({required this.message});
}
