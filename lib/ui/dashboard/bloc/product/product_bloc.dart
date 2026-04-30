import 'package:ecommerce_app/data/api/api_client.dart';
import 'package:ecommerce_app/data/model/product.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/product/product_event.dart';
import 'package:ecommerce_app/ui/dashboard/bloc/product/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/constants/api_constants.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final APIClient apiClient;

  ProductBloc({required this.apiClient}) : super(ProductInitialState()) {
    on<GetProductEvent>((event, emit) async {
      emit(ProductLoadingState());
      try {
        dynamic result = await apiClient.postAPI(
          url: APIConstants.productsEndPoint,
          reqBody: event.categoryId != null
              ? {"category_id": event.categoryId}
              : null,
        );

        if (result["status"]) {
          emit(
            ProductSuccessState(
              products: result["data"]
                  .map<Product>((e) => Product.fromJson(e))
                  .toList(),
            ),
          );
        } else {
          emit(ProductErrorState(errorMessage: result["message"]));
        }
      } catch (e) {
        emit(ProductErrorState(errorMessage: e.toString()));
      }
    });
  }
}
