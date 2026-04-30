import 'package:ecommerce_app/data/api/api_client.dart';
import 'package:ecommerce_app/data/model/order.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/constants/api_constants.dart';
import 'order_event.dart';
import 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final APIClient apiClient;

  OrderBloc({required this.apiClient}) : super(OrderInitialState()) {
    on<CreateOrderEvent>((event, emit) async {
      emit(OrderLoadingState());
      try {
        dynamic result = await apiClient.postAPI(
          url: APIConstants.createOrderEndPoint,
          reqBody: null,
        );
        if (result["status"]) {
          emit(CreateOrderSuccessState(message: result["message"]));
        } else {
          emit(OrderErrorState(errorMessage: result["message"]));
        }
      } catch (e) {
        emit(OrderErrorState(errorMessage: e.toString()));
      }
    });

    on<GetOrderEvent>((event, emit) async {
      emit(OrderLoadingState());
      try {
        dynamic result = await apiClient.postAPI(
          url: APIConstants.getOrderEndPoint,
          reqBody: null,
        );
        if (result["status"]) {
          emit(
            GetOrderSuccessState(
              orders: result["orders"]
                  .map<Order>((e) => Order.fromJSON(e))
                  .toList(),
            ),
          );
        } else {
          emit(OrderErrorState(errorMessage: result["message"]));
        }
      } catch (e) {
        emit(OrderErrorState(errorMessage: e.toString()));
      }
    });
  }
}
