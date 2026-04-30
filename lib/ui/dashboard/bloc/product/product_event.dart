abstract class ProductEvent {}

class GetProductEvent extends ProductEvent {
  final int? categoryId;

  GetProductEvent(this.categoryId);
}
