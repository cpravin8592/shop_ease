import 'package:ecommerce_app/data/api/api_client.dart';
import 'package:ecommerce_app/data/model/cart.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/cart/cart_event.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/cart/cart_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/constants/api_constants.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final APIClient apiClient;

  CartBloc({required this.apiClient}) : super(CartInitialState()) {
    on<AddToCartEvent>((event, emit) async {
      emit(CartLoadingState());
      try {
        dynamic result = await apiClient.postAPI(
          url: APIConstants.addToCartEndPoint,
          reqBody: {"product_id": event.prodId, "quantity": event.quantity},
        );
        if (bool.parse(result["status"].toString())) {
          emit(CartAddSuccessState(message: result["message"]));
        } else {
          emit(CartErrorState(errorMessage: result["message"]));
        }
      } catch (e) {
        emit(CartErrorState(errorMessage: e.toString()));
      }
    });

    on<GetCartEvent>((event, emit) async {
      emit(CartLoadingState());
      try {
        dynamic result = await apiClient.getAPI(
          url: APIConstants.viewCartEndPoint,
        );
        if (result["status"]) {
          emit(
            CartSuccessState(
              carts: result["data"]
                  .map<CartItem>((e) => CartItem.fromJSON(e))
                  .toList(),
            ),
          );
        } else {
          emit(CartErrorState(errorMessage: result["message"]));
        }
      } catch (e) {
        emit(CartErrorState(errorMessage: e.toString()));
      }
    });

    on<DecrementCartQtyEvent>((event, emit) async {
      emit(CartLoadingState());
      try {
        dynamic result = await apiClient.postAPI(
          url: APIConstants.decrementCartQtyEndPoint,
          reqBody: {"product_id": event.prodId, "quantity": event.qty},
        );

        if (result["status"]) {
          emit(CartDecrementQtySuccessState(message: result["message"]));
        } else {
          emit(CartErrorState(errorMessage: result["message"]));
        }
      } catch (e) {
        emit(CartErrorState(errorMessage: e.toString()));
      }
    });

    on<DeleteCartEvent>((event, emit) async {
      emit(CartLoadingState());
      try {
        dynamic result = await apiClient.postAPI(
          url: APIConstants.deleteCartEndPoint,
          reqBody: {"cart_id": event.cartId},
        );
        if (result["status"]) {
          emit(DeleteCartSuccessState(message: result["message"]));
        } else {
          emit(CartErrorState(errorMessage: result["message"]));
        }
      } catch (e) {
        emit(CartErrorState(errorMessage: e.toString()));
      }
    });
  }
}
