import 'package:ecommerce_app/data/model/order.dart';

abstract class OrderState {}

class OrderInitialState extends OrderState {}

class OrderLoadingState extends OrderState {}

class CreateOrderSuccessState extends OrderState {
  final String message;

  CreateOrderSuccessState({required this.message});
}

class OrderErrorState extends OrderState {
  final String errorMessage;

  OrderErrorState({required this.errorMessage});
}

class GetOrderSuccessState extends OrderState {
  final List<Order> orders;

  GetOrderSuccessState({required this.orders});
}
