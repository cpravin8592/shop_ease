abstract class CartEvent {}

class AddToCartEvent extends CartEvent {
  final int prodId, quantity;

  AddToCartEvent({required this.prodId, required this.quantity});
}

class GetCartEvent extends CartEvent {}

class DecrementCartQtyEvent extends CartEvent {
  final int prodId, qty;

  DecrementCartQtyEvent({required this.prodId, required this.qty});
}

class DeleteCartEvent extends CartEvent {
  final int cartId;

  DeleteCartEvent({required this.cartId});
}
